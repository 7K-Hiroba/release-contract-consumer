#!/usr/bin/env bash
set -euo pipefail
PACKAGE_DIR=$(cd "$(dirname "$0")/.." && pwd)
ROOT=$(cd "$PACKAGE_DIR/../.." && pwd)
CHART=${CHART_DIR:-$ROOT/charts/contract-smoke}
RENDERED=$(mktemp)
trap 'rm -f "$RENDERED"' EXIT
helm template contract-smoke "$CHART" --namespace contract-smoke --values "$PACKAGE_DIR/values-defaults.yaml" > "$RENDERED"
grep -q 'kind: Deployment' "$RENDERED"
grep -q 'kind: Service' "$RENDERED"
grep -q 'runAsNonRoot: true' "$RENDERED"
grep -q 'image: "nginxinc/nginx-unprivileged@sha256:' "$RENDERED"
