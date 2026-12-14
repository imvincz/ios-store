#!/usr/bin/env bash
# One-time: register your Apple Developer ID with AltStore PAL and get the
# security token to paste into App Store Connect
# (Users and Access -> Integrations -> Marketplace -> +).
#
# Usage: scripts/register-altstore.sh <DEVELOPER_ID> <EMAIL>
#   DEVELOPER_ID: App Store Connect -> your name (top right) -> Edit Profile -> Developer ID -> Copy
set -euo pipefail
[ $# -eq 2 ] || { echo "Usage: $0 <DEVELOPER_ID> <EMAIL>" >&2; exit 1; }
body=$(python3 -c 'import json,sys; print(json.dumps({"developerID": sys.argv[1], "email": sys.argv[2]}))' "$1" "$2")
curl -fsS -X POST https://api.altstore.io/register -H 'Content-Type: application/json' -d "$body"
echo
