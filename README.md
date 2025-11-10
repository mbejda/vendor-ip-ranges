# Vendor IP Ranges Downloader

This project provides a simple shell script that downloads raw IP range files from major cloud and CDN vendors.
Everything is saved into a timestamped folder like:

```
vendor-ip-ranges/20250101T150102Z/
```

## Quick Start

Download the script:

```bash
curl -fsSLo dl-vendor-ip-ranges.sh "https://raw.githubusercontent.com/mbejda/vendor-ip-ranges/dl-vendor-ip-ranges.sh"
```

Make it executable:

```bash
chmod +x dl-vendor-ip-ranges.sh
```

Run it:

```bash
./dl-vendor-ip-ranges.sh
```

By default, it creates a directory:

```
vendor-ip-ranges/<UTC_TIMESTAMP>/
```

and stores all vendor IP range files as-is, with zero processing.

## Vendor Download Links

| Vendor | Official IP Range Download |
|--------|------------------------------|
| **AWS** | https://ip-ranges.amazonaws.com/ip-ranges.json |
| **Google Cloud** | https://www.gstatic.com/ipranges/goog.json<br>https://www.gstatic.com/ipranges/cloud.json |
| **Microsoft Azure (Public Cloud)** | https://www.microsoft.com/en-us/download/details.aspx?id=56519 |
| **Cloudflare (text)** | https://www.cloudflare.com/ips-v4<br>https://www.cloudflare.com/ips-v6 |
| **Cloudflare (JSON API)** | https://api.cloudflare.com/client/v4/ips |
| **Fastly** | https://api.fastly.com/public-ip-list |
| **Oracle Cloud (OCI)** | https://docs.oracle.com/en-us/iaas/tools/public_ip_ranges.json |
| **DigitalOcean** | https://api.bgpview.io/asn/14061/prefixes |
| **GitHub (Meta IPs)** | https://api.github.com/meta |
| **CloudFront-only (optional)** | https://d7uri8nf7uskq.cloudfront.net/tools/list-cloudfront-ips |

## Notes

- AWS Lambda ranges are inside `ip-ranges.json` under `"service": "LAMBDA"`.
- CloudFront (and Lambda@Edge egress) appear in both `ip-ranges.json` and the CloudFront-only list.
- Azure Functions ranges exist inside Azure ServiceTags JSON (`AzureFunctions` tag).
- DigitalOcean does not publish a direct “ranges.json”; this script fetches ASN 14061 via BGPView.

## Script Included

This repository includes the script:

```
dl-vendor-ip-ranges.sh
```

It downloads raw IP ranges from:

- AWS
- Google
- Azure
- Cloudflare
- Fastly
- Oracle
- DigitalOcean
- GitHub Meta  
