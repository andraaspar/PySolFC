# Sourced at the start of each build step.  On failure, repeat the last
# lines of the step's output as an error annotation, which is shown on the
# public run page without signing in.
DIAG_LOG=$(mktemp)
exec > >(tee "$DIAG_LOG") 2>&1
trap 'rc=$?; sleep 1; msg=$(tail -n 30 "$DIAG_LOG" | tr -d "\r" | sed -e "s/%/%25/g" | awk "{printf \"%s%%0A\", \$0}"); echo "::error title=${DIAG_STEP:-step} failed (exit $rc)::$msg"; exit $rc' ERR
set -eEuo pipefail
