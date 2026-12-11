#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="${MCP_ENDPOINT:-https://www.oakspansupply.com/mcp/}"
CARD_URL="${MCP_CARD_URL:-https://www.oakspansupply.com/.well-known/mcp/server-card.json}"

echo "1. Checking discovery card: $CARD_URL"
curl -fsS "$CARD_URL" | python3 -c "import json,sys; d=json.load(sys.stdin); assert d['name']=='oakspan-supply-procurement' and len(d['tools'])>=12; print('   OK:', d['title'], f'({len(d[\"tools\"])} tools)')"

echo "2. Checking initialize: $ENDPOINT"
curl -fsS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"smoke-test","version":"1.0.0"}}}' \
  | python3 -c "import json,sys; d=json.load(sys.stdin); print('   OK: protocol', d['result']['protocolVersion'])"

echo "3. Checking tools/list"
curl -fsS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}' \
  | python3 -c "import json,sys; d=json.load(sys.stdin); names=[t['name'] for t in d['result']['tools']]; assert len(names)>=12; print('   OK:', ', '.join(names))"

echo "4. Checking search_industrial_parts"
curl -fsS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"search_industrial_parts","arguments":{"query":"self dumping hopper","limit":2}}}' \
  | python3 -c "import json,sys; d=json.load(sys.stdin); sc=d['result']['structuredContent']; assert sc['ok'] and sc['total_matches']>0; print('   OK:', sc['total_matches'], 'matches; top:', sc['items'][0]['sku'], sc['items'][0]['name'])"

echo "5. Checking estimate_landed_cost (LTL to 78758)"
curl -fsS -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"estimate_landed_cost","arguments":{"lines":[{"sku":"OKS-HOP-VF-D-75-LD","qty":1}],"zip":"78758"}}}' \
  | python3 -c "import json,sys; d=json.load(sys.stdin); sc=d['result']['structuredContent']; assert sc['ok'] and sc['merchandise_subtotal_usd']>0 and sc['shipping_breakdown']['ltl_freight_usd']>0; print('   OK: merch=$' + str(sc['merchandise_subtotal_usd']), 'LTL=$' + str(sc['shipping_breakdown']['ltl_freight_usd']), 'total=$' + str(sc.get('estimated_total_usd', sc['merchandise_subtotal_usd'] + sc['shipping_breakdown']['ltl_freight_usd'])))"

echo "All Oakspan Supply MCP live smoke checks passed."
