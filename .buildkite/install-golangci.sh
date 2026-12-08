#!/usr/bin/env bash
# Install golangci-lint at the version pinned by .github/actions/golangci-lint
# (v2.14.0). Sourced after setup-go.sh. Requires Go already on PATH.
GOLANGCI_VERSION="${GOLANGCI_VERSION:-v2.14.0}"
mkdir -p /tmp/bin
if ! /tmp/bin/golangci-lint version 2>/dev/null | grep -q "${GOLANGCI_VERSION#v}"; then
  echo "--- Installing golangci-lint ${GOLANGCI_VERSION}"
  curl -fsSL https://raw.githubusercontent.com/golangci/golangci-lint/HEAD/install.sh \
    | sh -s -- -b /tmp/bin "${GOLANGCI_VERSION}"
fi
export PATH="/tmp/bin:${PATH}"
golangci-lint version
