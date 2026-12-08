#!/usr/bin/env bash
# Install the Node version pinned by frontend/.nvmrc (26.14.0) and enable
# corepack so pnpm resolves to the version pinned in frontend/package.json
# ("packageManager": "pnpm@12.16.1"). Sourced by frontend steps.
NODE_VERSION="${NODE_VERSION:-26.14.0}"
if [ "$(node -v 2>/dev/null)" != "v${NODE_VERSION}" ]; then
  echo "--- :nodejs: Installing Node ${NODE_VERSION}"
  curl -fsSL "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.gz" -o /tmp/node.tar.gz
  rm -rf /tmp/node && mkdir -p /tmp/node
  tar -xzf /tmp/node.tar.gz -C /tmp/node --strip-components=1
fi
export PATH="/tmp/node/bin:${PATH}"
# Skip heavy browser/binary downloads on install (mirrors .github/actions/setup-frontend).
export CYPRESS_INSTALL_BINARY=0
export PUPPETEER_SKIP_DOWNLOAD=true
export PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1
# Install pnpm at the pinned version directly via npm. corepack is avoided: the
# version bundled with this Node ships signing keys too old to verify pnpm's
# registry signature ("Cannot find matching keyid").
PNPM_VERSION="${PNPM_VERSION:-12.16.1}"
if [ "$(pnpm --version 2>/dev/null)" != "${PNPM_VERSION}" ]; then
  echo "--- :pnpm: Installing pnpm ${PNPM_VERSION}"
  npm install -g "pnpm@${PNPM_VERSION}"
fi
node -v
pnpm --version
