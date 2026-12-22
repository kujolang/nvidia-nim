#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
KUJO_BIN="${KUJO_BIN:-$(command -v kujo)}"
AI_SDK_ROOT="${AI_SDK_ROOT:-$ROOT/kennel_packages/ai-sdk}"
if [[ -f "$AI_SDK_ROOT/src/ai_sdk.kujo" ]]; then
  AI_SDK_ROOT="$(cd "$AI_SDK_ROOT" && pwd)"
  export KUJO_MODULE_PATH="$AI_SDK_ROOT${KUJO_MODULE_PATH:+:$KUJO_MODULE_PATH}"
fi
cd "$ROOT"
"$KUJO_BIN" test-run tests/native_tests.kujo
"$KUJO_BIN" test-run tests/driver_tests.kujo
echo "NVIDIA NIM offline release gate: PASS (native and driver fixtures)"

# Missing credentials must produce a controlled failure before reading response data.
status=0
output="$(env -i KUJO_MODULE_PATH="${KUJO_MODULE_PATH:-}" "$KUJO_BIN" run --allow-env-read --allow-fs-read examples/quickstart.kujo 2>&1)" || status=$?
if [[ "$status" != 1 || "$output" != *"request failed."* ]]; then
    echo "Expected a credential-free quickstart diagnostic" >&2
    exit 1
fi
