#!/usr/bin/env bash
set -euo pipefail

# Safe shell script template for automation runs.
# Usage: ./safe-shell-template.sh --dry-run

DRY_RUN=true

while [[ $# -gt 0 ]]; do
  case $1 in
    --dry-run) DRY_RUN=true; shift ;;
    --apply) DRY_RUN=false; shift ;;
    -h|--help) echo "Usage: $0 [--dry-run|--apply]"; exit 0 ;;
    *) echo "Unknown arg: $1"; exit 1 ;;
  esac
done

log() { echo "[SAFE-SCRIPT] $*"; }

run_cmd() {
  if [ "$DRY_RUN" = true ]; then
    log "DRY RUN: $*"
  else
    log "RUN: $*"
    eval "$*"
  fi
}

# Example safe operations (replace with actual safe commands)
run_cmd "echo 'Listing current directory' && ls -la"
# Placeholder: inspect pod logs (replace namespace/pod)
run_cmd "echo 'kubectl get pods -n my-namespace'"

log "Script finished. DRY_RUN=$DRY_RUN"
