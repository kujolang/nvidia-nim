# Changelog

## 0.2.0 - 2026-12-22

- Scope hosted credentials and preserve inference options and stream receipts.
- Verified offline with Kujo 1.11.0 and Kennel 1.2.1. The package pins AI SDK commit f3126dded28102f40d0ddecd50a559105c66f905. This commit is newer than AI SDK v1.2.0. The driver tests require the pinned SDK and fail with v1.2.0.

- Scope ambient NVIDIA credentials to the hosted endpoint and retain explicit authentication for self-managed HTTPS deployments.
- Bound native response bodies, disable redirects, and redact configured credentials in provider data.
- Preserve SDK tool turns, structured output, and terminal streaming receipts with the pinned AI SDK and Kujo 1.6.0 or later.

## 0.1.1 - 2026-08-27

- Refreshed release evidence and distribution documentation.

## 0.1.1 - 2026-08-27

- Initial NVIDIA NIM OpenAI-compatible provider.
