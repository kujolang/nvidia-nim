# NVIDIA NIM Implementation Report

## Executive Summary

OpenAI-compatible NIM chat provider with hosted and self-managed endpoint
configuration.

## Official API Evidence

- [NVIDIA NIM quickstart](https://docs.nvidia.com/nim/large-language-models/get-started/quickstart)
- [NVIDIA NIM API reference](https://docs.nvidia.com/nim/large-language-models/reference/api-reference)
- https://build.nvidia.com/explore/discover

## Evidence Date

2026-08-27.

## Protocol Classification

OPENAI-COMPATIBLE PRIMARY with hosted/self-managed deployment modes.

## Native Center / Coverage

Model inference, endpoint selection, bearer auth, and chat completions.

## AI SDK Applicability Matrix

| Operation | Classification |
|---|---|
| Chat | AI SDK CHAT MAPPABLE |
| Embeddings/rerank | NATIVE ONLY / not claimed |

## Public Exports

`create_client`, `chat`, `nvidia_nim_provider`, `nvidia_nim_driver`.

## Kujo Requirement / Dependencies

The current source requires Kujo 1.6.0 or later. Kennel pins AI SDK commit `f3126dded28102f40d0ddecd50a559105c66f905`.

## Authentication / Security

Hosted NIM uses `NVIDIA_API_KEY` by default. Self-managed HTTPS endpoints can use their own explicit key or run anonymously. Native responses enforce an 8 MiB body limit and redact the configured credential. The SDK enforces the configured origin and protected headers. Both paths disable redirects.

## Tests / Distribution

The offline gate covers endpoint and bearer handling, malformed and escaped responses, structured requests and tool turns, and complete SSE streams with usage receipts.

## Live Validation

SKIPPED — credentials/environment unavailable.

## AI SDK Changes / Kujo Changes / Kennel Changes

None.

## Contract Conformance / Limitations

See `NVIDIA_NIM_PROVIDER_PACKAGE_CONFORMANCE.md`. Model listing, health, and
non-chat task surfaces are outside this early release.
