#!/usr/bin/env bash
# Permanent public deploy via Vercel — URL works 24/7
#
#   export VERCEL_TOKEN="..."      https://vercel.com/account/tokens
#   export VERCEL_INSECURE_TLS=1   # only if corporate VPN SSL errors
#   ./deploy.sh
#
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "$ROOT/scripts/load-env.sh"
load_root_env "$ROOT"
LINK_FILE="$ROOT/.devopsinfra/DEPLOY-LINK.txt"
LOG="$ROOT/.devopsinfra/deploy.log"

setup_node_tls() {
  if [ -z "${NODE_EXTRA_CA_CERTS:-}" ] && [ "$(uname -s)" = "Darwin" ]; then
    local bundle="$ROOT/.devopsinfra/macos-ca-bundle.pem"
    if [ ! -f "$bundle" ]; then
      security find-certificate -a -p /System/Library/Keychains/SystemRootCertificates.keychain \
        /Library/Keychains/System.keychain 2>/dev/null > "$bundle" || true
    fi
    [ -s "$bundle" ] && export NODE_EXTRA_CA_CERTS="$bundle"
  fi
  if [ "${VERCEL_INSECURE_TLS:-}" = "1" ]; then
    export NODE_TLS_REJECT_UNAUTHORIZED=0
    echo "[deploy] VERCEL_INSECURE_TLS=1 — TLS verification disabled (corporate proxy workaround)"
  fi
}

run_vercel_deploy() {
  local -a args=(deploy --prod --yes)
  if [ -n "${VERCEL_TOKEN:-}" ]; then
    args+=(--token "$VERCEL_TOKEN")
  fi
  cd "$ROOT/dashboard"
  # Upload source + public/reports; Vercel runs npm run build remotely
  npx --yes vercel "${args[@]}"
}

extract_url() {
  local alias
  alias=$(grep 'Aliased' "$LOG" 2>/dev/null | grep -oE 'https://[a-zA-Z0-9.-]+\.vercel\.app' | head -1 || true)
  if [ -n "$alias" ]; then
    echo "$alias"
    return
  fi
  grep -oE 'https://[a-zA-Z0-9.-]+\.vercel\.app' "$LOG" 2>/dev/null \
    | grep -Ev 'vercel\.app/(builds|docs)' | tail -1 || true
}

print_success() {
  local url="$1"
  echo "PUBLIC_URL=${url}" > "$LINK_FILE"
  echo "HUB_URL=${url}/hub" >> "$LINK_FILE"
  echo ""
  echo "══════════════════════════════════════════════════════════"
  echo "  PERMANENT LINK (share anytime):"
  echo "  ${url}/hub"
  echo ""
  echo "  Dashboard: ${url}/"
  echo "══════════════════════════════════════════════════════════"
  echo ""
  echo "Saved to .devopsinfra/DEPLOY-LINK.txt"
}

if [ -z "${VERCEL_TOKEN:-}" ] && ! npx vercel whoami &>/dev/null 2>&1; then
  echo "Set your Vercel token first:"
  echo "  export VERCEL_TOKEN=\"...\"   # https://vercel.com/account/tokens"
  exit 1
fi

chmod +x "$ROOT/scripts/build-for-deploy.sh"
"$ROOT/scripts/build-for-deploy.sh"
mkdir -p "$ROOT/.devopsinfra"
setup_node_tls

echo "Deploying to Vercel..."
if run_vercel_deploy 2>&1 | tee "$LOG"; then
  :
elif grep -qiE 'local issuer certificate|unable to get local issuer' "$LOG"; then
  echo ""
  echo "[deploy] Retrying with VERCEL_INSECURE_TLS=1 ..."
  export VERCEL_INSECURE_TLS=1
  setup_node_tls
  run_vercel_deploy 2>&1 | tee "$LOG"
else
  exit 1
fi

URL=$(extract_url)
if [ -z "$URL" ]; then
  echo "Check https://vercel.com/dashboard — project may be deployed as 'dashboard'"
  grep -iE 'https://|Production|Deployed' "$LOG" | tail -5 || true
  exit 1
fi

print_success "$URL"
