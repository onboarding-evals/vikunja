#!/usr/bin/env bash
# Install the Go toolchain pinned by go.mod (go 1.27.0) and put the project's
# `go tool mage` + any `go install`-ed binaries on PATH. Sourced by steps.
# Module/build caches stay at their defaults ($HOME/...), outside the checkout,
# so `./...` and golangci-lint never descend into cached module sources.
GO_VERSION="${GO_VERSION:-1.27.0}"
if [ "$(go env GOVERSION 2>/dev/null)" != "go${GO_VERSION}" ]; then
  echo "--- :golang: Installing Go ${GO_VERSION}"
  curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -o /tmp/go.tar.gz
  rm -rf /tmp/go
  tar -C /tmp -xzf /tmp/go.tar.gz
fi
export PATH="/tmp/go/bin:${PATH}"
export GOBIN="/tmp/bin"
mkdir -p "$GOBIN"
export PATH="$GOBIN:${PATH}"
export DO_NOT_TRACK=1
go version
