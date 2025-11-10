#!/usr/bin/env bash
set -euo pipefail

OUTDIR="${1:-vendor-ip-ranges}"
TS="$(date -u +%Y%m%dT%H%M%SZ)"
DEST="$OUTDIR/$TS"
mkdir -p "$DEST"

fetch() { curl -fsSL "$1" -o "$2"; }

echo "==> AWS"
fetch "https://ip-ranges.amazonaws.com/ip-ranges.json" "$DEST/aws-ip-ranges.json"

echo "==> Google"
fetch "https://www.gstatic.com/ipranges/goog.json" "$DEST/google-goog.json"
fetch "https://www.gstatic.com/ipranges/cloud.json" "$DEST/google-cloud.json"

echo "==> Cloudflare (text lists)"
fetch "https://www.cloudflare.com/ips-v4" "$DEST/cloudflare-ips-v4.txt"
fetch "https://www.cloudflare.com/ips-v6" "$DEST/cloudflare-ips-v6.txt"

echo "==> Cloudflare (JSON API)"
fetch "https://api.cloudflare.com/client/v4/ips" "$DEST/cloudflare-ips.json"

echo "==> Fastly"
fetch "https://api.fastly.com/public-ip-list" "$DEST/fastly-public-ip-list.json"

echo "==> Oracle Cloud (OCI)"
fetch "https://docs.oracle.com/en-us/iaas/tools/public_ip_ranges.json" "$DEST/oci-public-ip-ranges.json"

echo "==> Microsoft Azure (auto-detect JSON or ZIP)"
AZ_DETAILS="https://www.microsoft.com/en-us/download/details.aspx?id=56519"
AZ_URL="$(curl -fsSL "$AZ_DETAILS" \
  | grep -oE 'https://download\.microsoft\.com/[^"]*ServiceTags_Public_[0-9]{8}\.json(\.zip)?' \
  | head -n1 || true)"

if [[ -n "${AZ_URL:-}" ]]; then
  AZ_NAME="$(basename "$AZ_URL")"
  echo "Downloading $AZ_NAME"
  curl -fsSL "$AZ_URL" -o "$DEST/$AZ_NAME"
else
  echo "Azure link not found on details page" >&2
fi

echo "==> DigitalOcean (ASN JSON)"
DO_ASN="14061"
fetch "https://api.bgpview.io/asn/${DO_ASN}/prefixes" "$DEST/digitalocean-as${DO_ASN}-prefixes.json"

echo "==> GitHub (Meta JSON)"
fetch "https://api.github.com/meta" "$DEST/github-meta.json"

echo "==> Summary"
for f in "$DEST"/*; do
  printf "%s\t%s bytes\n" "$(basename "$f")" "$(wc -c < "$f")"
done
