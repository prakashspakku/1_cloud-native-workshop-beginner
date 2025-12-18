#!/usr/bin/env bash
set -euo pipefail
source ../scripts/common.sh || true
NAMESPACE=${1:-workshop}

echo "[$TS] Deleting namespace: $NAMESPACE"
kubectl delete namespace "$NAMESPACE" --ignore-not-found
