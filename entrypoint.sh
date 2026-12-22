#!/bin/bash
set -eo pipefail

# Ensure exactly one argument was passed
if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <complete|fail>" >&2
  exit 1
fi

STATUS="$1"

case "$STATUS" in
  complete)
    # Status is owned by the Massdriver backend, which watches the Workflow.
    echo "Deployment ${MASSDRIVER_DEPLOYMENT_ID:-} complete"
    ;;
  fail)
    echo "Deployment ${MASSDRIVER_DEPLOYMENT_ID:-} failed"
    ;;
  *)
    echo "Error: Invalid status '$STATUS'. Must be 'complete' or 'fail'." >&2
    exit 1
    ;;
esac