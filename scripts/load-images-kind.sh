#!/usr/bin/env bash
set -euo pipefail
if [ $# -lt 1 ]; then
  echo "Usage: $0 image1 [image2 ...]"
  exit 1
fi
for img in "$@"; do
  echo "Loading $img into Kind cluster"
  kind load docker-image "$img"
done
