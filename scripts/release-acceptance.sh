#!/usr/bin/env bash
# Release acceptance: red until everything holds. Exit 0 only when all checks pass.
# Usage: this script <version, e.g. v2.2.0> [--local]
#   --local skips the Docker and Public sections (pre-release use) and ends with LOCAL GREEN, never ACCEPTANCE GREEN.
# Runs from a frozen copy of itself (bash reads scripts piece by piece; an edit mid-run would break it).
if [ -z "${HAP_ACCEPT_FROZEN:-}" ]; then
  SNAP="$(mktemp)"; cp "${BASH_SOURCE[0]}" "$SNAP"
  HAP_ACCEPT_FROZEN=1 HAP_ACCEPT_REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)" bash "$SNAP" "$@"; rc=$?
  rm -f "$SNAP"; exit $rc
fi
set -u
VERSION=""; LOCAL=0
for a in "$@"; do
  case "$a" in
    --local) LOCAL=1 ;;
    v[0-9]*) VERSION="$a" ;;
    *) echo "usage: acceptance script vX.Y.Z [--local]" >&2; exit 2 ;;
  esac
done
[ -n "$VERSION" ] || { echo "usage: acceptance script vX.Y.Z [--local]" >&2; exit 2; }
V="${VERSION#v}"
R="$HAP_ACCEPT_REPO"; cd "$R" || exit 1
WF="agentic-ai""-dev-workflow"
TERMS="${HAP_PRIVATE_TERMS:-$HOME/Projekte/$WF/ops/hap-v2/private-terms.txt}"
NOTES="${HAP_RELEASE_NOTES:-}"
GH_REPO=ottoinator/human-agent-process
fail=0; T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
ok()  { echo "PASS $1"; }
bad() { echo "FAIL $1"; fail=1; }
check() { local n="$1"; shift; if "$@" >"$T/last.log" 2>&1; then ok "$n"; else bad "$n ($(tail -n 2 "$T/last.log" | tr '\n' ' '))"; fi; }
# copy of the working tree without .git and node_modules
tcopy() { local d="$T/$1"; mkdir -p "$d"; tar -c --exclude=.git --exclude=node_modules -f - . | tar -x -C "$d" -f -; echo "$d"; }
BLOCKS="plugins/human-agent-process/policy/CLAUDE.block.md plugins/human-agent-process/policy/AGENTS.block.md"
PHRASES=("goal file" "size the model to the stage" "delegates non-trivial builds to the implementer" "Parallel builds only on disjoint components" "check the real path at once" "progress toward the goal" "already does this job" "learning-loop")
MARK="Module: learning loop"
LIMIT="$(node -e 'import("./scripts/build.mjs").then(m=>console.log(m.BLOCK_LIMIT))')"

echo "## Local ($VERSION)"
check "build --check is clean" node scripts/build.mjs --check
check "npm test" npm test --silent
for p in claude codex; do
  node scripts/build.mjs --block "$p" --modules all >"$T/all-$p.md" 2>"$T/err" && sz=$(wc -c <"$T/all-$p.md") && [ "$sz" -le "${LIMIT:-0}" ] \
    && ok "$p block with all modules is $sz bytes (limit $LIMIT)" || bad "$p block with all modules within limit"
  node scripts/build.mjs --block "$p" --modules -learning-loop >"$T/off-$p.md" 2>/dev/null && ! grep -q "$MARK" "$T/off-$p.md" \
    && ok "$p: -learning-loop builds and lacks the module text" || bad "$p: -learning-loop builds and lacks the module text"
  node scripts/build.mjs --block "$p" --modules none >"$T/none-$p.md" 2>/dev/null && ! grep -q "$MARK" "$T/none-$p.md" \
    && ok "$p: none builds and lacks the module text" || bad "$p: none builds and lacks the module text"
  grep -q "$MARK" "$T/all-$p.md" && ok "$p: all modules include learning-loop text" || bad "$p: all modules include learning-loop text"
done
for f in $BLOCKS; do
  for ph in "${PHRASES[@]}"; do
    grep -q -- "$ph" "$f" && ok "$(basename "$f"): has \"$ph\"" || bad "$(basename "$f"): lacks \"$ph\""
  done
  h="$(sed -n '1s/^<!-- human-agent-process:begin v\([^ ]*\) .*/\1/p' "$f")"
  [ "$h" = "$V" ] && ok "$(basename "$f") header version $V" || bad "$(basename "$f") header version is '$h', expected $V"
done
for spec in "package.json:.version" "plugins/human-agent-process/.claude-plugin/plugin.json:.version" "plugins/human-agent-process/.codex-plugin/plugin.json:.version" ".claude-plugin/marketplace.json:.plugins[0].version" ".agents/plugins/marketplace.json:.plugins[0].version"; do
  f="${spec%%:*}"; expr="${spec#*:}"
  got="$(node -e 'const j=JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"));const e=process.argv[2].slice(1).replace(/\[(\d+)\]/g,".$1").split(".").filter(Boolean);console.log(e.reduce((o,k)=>o?.[k],j))' "$f" "$expr")"
  [ "$got" = "$V" ] && ok "version $V in $f" || bad "version in $f is '$got', expected $V"
done

echo "## Negative controls"
d="$(tcopy neg-leak)"; printf 'see /%s/someone/x\n' Users >> "$d/README.md"
if node scripts/leak-scan.mjs --root "$d" >/dev/null 2>&1; then bad "planted private path was NOT detected"; else ok "planted private path turns leak scan red"; fi
d="$(tcopy neg-size)"; for i in $(seq 1 300); do printf 'filler words to exceed the limit. ' >> "$d/core/policy/modules/growth.md"; done
if (cd "$d" && node scripts/build.mjs >/dev/null 2>&1); then bad "oversized module did NOT fail the build"; else ok "oversized module fails the build"; fi
d="$(tcopy neg-version)"; sed -i.bak "s/\"version\": \"$V\"/\"version\": \"9.9.9\"/" "$d/.claude-plugin/marketplace.json"; rm -f "$d/.claude-plugin/marketplace.json.bak"
if (cd "$d" && node scripts/build.mjs --check >/dev/null 2>&1); then bad "drifted manifest version NOT detected by build --check"; else ok "drifted manifest version fails build --check"; fi

if [ "$LOCAL" = 0 ]; then
  echo "## Docker tests (committed HEAD)"
  if bash scripts/qa.sh >"$T/qa.log" 2>&1; then ok "Docker QA passed"; else bad "Docker QA (tail: $(tail -n 3 "$T/qa.log" | tr '\n' ' '))"; fi
  for t in "claude: positive" "claude: negative - nothing from files" "codex: positive" "codex: negative - nothing from files" "codex installer: keeps foreign hooks"; do
    grep -q "^ok .*$t" "$T/qa.log" && ok "test ran and passed: $t" || bad "test missing or failed: $t"
  done
  for t in "learning-loop skill shipped in the Claude plugin" "learning-loop skill in Codex fallback dir" "learning-loop module text present by default" "learning-loop opt-out removes module text"; do
    grep -q "^PASS $t" "$T/qa.log" && ok "smoke check passed: $t" || bad "smoke check missing or failed: $t"
  done
fi

echo "## Leak scan"
check "leak scan, working tree, with private terms" env HAP_PRIVATE_TERMS="$TERMS" node scripts/leak-scan.mjs
check "leak scan, history, with private terms" env HAP_PRIVATE_TERMS="$TERMS" node scripts/leak-scan.mjs --history
if [ -n "$NOTES" ]; then
  if [ -f "$NOTES" ]; then mkdir -p "$T/notes" && cp "$NOTES" "$T/notes/RELEASE_NOTES.md"; check "leak scan, release notes" env HAP_PRIVATE_TERMS="$TERMS" node scripts/leak-scan.mjs --root "$T/notes"
  else bad "HAP_RELEASE_NOTES points at a missing file"; fi
else echo "NOTE release notes not scanned (HAP_RELEASE_NOTES unset)"
fi

if [ "$LOCAL" = 0 ]; then
  echo "## Public"
  git fetch -q origin --tags || bad "fetch origin"
  check "repo is PUBLIC (gh)" bash -c "[ \"\$(gh repo view $GH_REPO --json visibility -q .visibility)\" = PUBLIC ]"
  check "origin/main == local HEAD (nothing unpushed)" bash -c '[ "$(git rev-parse origin/main)" = "$(git rev-parse HEAD)" ]'
  check "release $VERSION exists" gh release view "$VERSION" -R "$GH_REPO"
  check "tag $VERSION points at origin/main" bash -c "[ \"\$(git rev-parse '$VERSION^{commit}')\" = \"\$(git rev-parse origin/main)\" ]"
  check "CHANGELOG has ## $V" grep -q "^## $V" CHANGELOG.md
  check "latest CI run on main succeeded on HEAD" bash -c "[ \"\$(gh run list -R $GH_REPO --branch main -L 1 --json conclusion,headSha -q '.[0].conclusion + \" \" + .[0].headSha')\" = \"success \$(git rev-parse HEAD)\" ]"
fi

if [ "$fail" != 0 ]; then echo "ACCEPTANCE RED"; exit 1; fi
if [ "$LOCAL" = 1 ]; then echo "LOCAL GREEN (Docker and Public sections skipped; not a release acceptance)"; exit 0; fi
echo "ACCEPTANCE GREEN"; exit 0
