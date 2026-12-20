#!/bin/sh
# Self-test for scripts/check_install.sh: it must pass on an intact install and fail
# when a required file or a CLAUDE.md marker is missing. Each case runs on a temporary
# copy of the repository, so the working tree is never touched.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
failures=0

# run_case NAME EXPECTED(ok|fail) EXPECTED_TEXT MUTATION...
run_case() {
  name=$1; expected=$2; text=$3; shift 3
  rm -rf "$tmp/repo"; mkdir "$tmp/repo"
  tar --exclude=.git -cf - -C "$root" . | tar -xf - -C "$tmp/repo"
  (cd "$tmp/repo" && "$@")
  if (cd "$tmp/repo" && sh scripts/check_install.sh) >"$tmp/out" 2>&1; then got=ok; else got=fail; fi
  if [ "$got" = "$expected" ] && grep -qF -- "$text" "$tmp/out"; then
    echo "PASS  $name"
  else
    echo "FAIL  $name (expected $expected with \"$text\", got $got):"; sed 's/^/      /' "$tmp/out"
    failures=$((failures + 1))
  fi
}

drop_line() { grep -vF -- "$1" "$2" > "$2.tmp" || true; mv "$2.tmp" "$2"; }

run_case "intact install passes" ok "installation structure OK" true
run_case "missing .claude/ROUTER.md fails" fail "MISSING: .claude/ROUTER.md" rm .claude/ROUTER.md
run_case "missing G0 approval policy fails" fail "MISSING: .claude/governance/g0/governance/APPROVAL_POLICY.yaml" \
  rm .claude/governance/g0/governance/APPROVAL_POLICY.yaml
run_case "missing template fails" fail "MISSING: templates/EVIDENCE_LOG.md" rm templates/EVIDENCE_LOG.md
run_case "missing CLAUDE.md end marker fails" fail "MISSING marker in CLAUDE.md: GALA-CLAUDE-OS:END" \
  drop_line "GALA-CLAUDE-OS:END" CLAUDE.md

if [ "$failures" -eq 0 ]; then echo "check_install self-test: all cases passed"; else exit 1; fi
