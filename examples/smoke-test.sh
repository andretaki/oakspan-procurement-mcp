#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="${MCP_ENDPOINT:-https://www.oakspansupply.com/mcp/}"
CARD_URL="${MCP_CARD_URL:-https://www.oakspansupply.com/.well-known/mcp/server-card.json}"

echo "1. Checking discovery cards (MCP, A2A, UCP, OpenAPI)"
curl -fsS "$CARD_URL" | python3 -c "import json,sys; d=json.load(sys.stdin); assert d['name']=='oakspan-supply-procurement' and len(d['tools'])>=49; print('   OK MCP card:', d['title'], f'v{d[\"version\"]} ({len(d[\"tools\"])} tools)')"
curl -fsS "https://www.oakspansupply.com/.well-known/agent-card.json" | python3 -c "import json,sys; d=json.load(sys.stdin); assert d.get('name'); print('   OK A2A card:', d['name'])"
curl -fsS "https://www.oakspansupply.com/.well-known/ucp.json" | python3 -c "import json,sys; d=json.load(sys.stdin); assert d.get('ucp_version'); print('   OK UCP manifest:', d['ucp_version'])"
curl -fsS "https://www.oakspansupply.com/.well-known/openapi.json" | python3 -c "import json,sys; d=json.load(sys.stdin); assert d.get('openapi')=='3.1.0'; print('   OK OpenAPI:', d['openapi'])"

echo "2. Checking initialize: $ENDPOINT"
curl -fsS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"smoke-test","version":"3.8.0"}}}' \
  | python3 -c "import json,sys; d=json.load(sys.stdin); print('   OK: protocol', d['result']['protocolVersion'])"

echo "3. Checking tools/list (49 tools)"
curl -fsS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}' \
  | python3 -c "import json,sys; d=json.load(sys.stdin); names=[t['name'] for t in d['result']['tools']]; assert len(names)>=49 and 'parse_and_price_bom' in names and 'find_direct_equivalent' in names and 'get_vendor_compliance_packet' in names; print('   OK:', len(names), 'tools live')"

echo "4. Checking REST part JSON (/mcp/part/OKS-LBW-BP-4030.json)"
curl -fsS "https://www.oakspansupply.com/mcp/part/OKS-LBW-BP-4030.json" \
  | python3 -c "import json,sys; d=json.load(sys.stdin); assert d['ok'] and d['sku']=='OKS-LBW-BP-4030'; print('   OK:', d['sku'], d['name'], '$' + str(d['price_usd']))"

echo "5. Checking get_vendor_compliance_packet"
curl -fsS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"get_vendor_compliance_packet","arguments":{}}}' \
  | python3 -c "import json,sys; d=json.load(sys.stdin); sc=d['result']['structuredContent']; ids=sc['identifiers']; assert sc['ok'] and ids['cage_code']=='281U1'; print('   OK: CAGE', ids['cage_code'], 'DUNS', ids['duns_number'])"

echo "6. Checking search_industrial_parts"
curl -fsS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"search_industrial_parts","arguments":{"query":"self dumping hopper","limit":2}}}' \
  | python3 -c "import json,sys; d=json.load(sys.stdin); sc=d['result']['structuredContent']; assert sc['ok'] and sc['total_matches']>0; print('   OK:', sc['total_matches'], 'matches; top:', sc['items'][0]['sku'], sc['items'][0]['name'])"

echo "All Oakspan Supply MCP v3.8.0 live smoke checks passed."
