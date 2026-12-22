#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="pathnex-multiregion"
MANIFEST_DIR="Week3/Day16/Kubernetes"
MODE="--dry-run"
CONTEXT=""

usage() {
  echo "Usage: $0 --context CONTEXT [--dry-run | --apply]"
  exit 1
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --context)
      CONTEXT="${2:?Context name required}"
      shift 2
      ;;
    --dry-run)
      MODE="--dry-run"
      shift
      ;;
    --apply)
      MODE="--apply"
      shift
      ;;
    *)
      usage
      ;;
  esac
done

if [[ -z "$CONTEXT" ]]; then
  usage
fi

if ! kubectl config get-contexts "$CONTEXT" -o name | grep -q .; then
  echo "ERROR: Kubernetes context '$CONTEXT' not found."
  exit 1
fi

echo "Target context: $CONTEXT"
echo "Namespace: $NAMESPACE"
echo "Mode: $MODE"

for FILE in namespace.yaml deployment.yaml service.yaml; do
  echo "Processing $FILE..."

  if [[ "$MODE" == "--apply" ]]; then
    kubectl --context "$CONTEXT" apply -f "$MANIFEST_DIR/$FILE"
  else
    kubectl --context "$CONTEXT" apply --dry-run=client -f "$MANIFEST_DIR/$FILE"
  fi
done

echo "Multi-region deployment script completed."
