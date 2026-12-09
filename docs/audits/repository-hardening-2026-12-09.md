# nvidia-nim repository hardening

## Native transport result verification

Reviewed this boundary on `main` at `29626eb7eb3484ec4dde95293191186cd73829b7`. When a native transport returned a plain dictionary, Kujo did not enter the named fallback arm of the Result match. The public method returned no usable failure envelope and the fixture failed when it tried to read the result. The request boundary now checks for a Result before matching and uses its established failure shape.

The added test failed with an invalid index operation before the change. The offline release gate passed 11 tests afterward on Kujo 1.10.0 with the SDK source at the manifest pin. `git diff --check` passed. No live calls or performance measurements were needed for this error-path correction.
