# Oakspan Supply — Public Industrial MRO & LTL Procurement MCP Server
[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-andretaki-oakspan-procurement-mcp-215479be/badge.svg)](https://www.tensorblock.co/mcp/servers/github-andretaki-oakspan-procurement-mcp-215479be)


[![Oakspan Supply MCP connector](https://glama.ai/mcp/connectors/io.github.andretaki/oakspan-procurement-mcp/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.andretaki/oakspan-procurement-mcp)

A free, unauthenticated remote **Model Context Protocol (MCP)** server (`v1.4.0`, **19 tools**) for industrial MRO, material handling, labware, cleanroom, packaging, and safety procurement — with **live UPS parcel and LTL truck freight quoting** to any lower-48 US ZIP code and **12 deterministic OSHA/ASME/CGA/EPA/DOT/NMFC/ISO/AWWA engineering & packaging calculators**.

- **Remote MCP Endpoint:** `https://www.oakspansupply.com/mcp/`
- **Developer Docs:** `https://www.oakspansupply.com/developers/`
- **Server Discovery Card:** `https://www.oakspansupply.com/.well-known/mcp/server-card.json` (also `/.well-known/mcp.json`)
- **Glama Connector & Inspector:** `https://glama.ai/mcp/connectors/io.github.andretaki/oakspan-procurement-mcp`
- **Serverdex:** `https://serverdex.io/server/io-github-andretaki-oakspan-procurement-mcp`
- **Transport:** Stateless Streamable HTTP (JSON-RPC 2.0, MCP `2025-06-18` / `2025-03-26` / `2024-11-05`)
- **Auth:** None required (public, rate-limited)

---

## Why This Exists

Most industrial distributors hide prices behind B2B logins, strip manufacturer part numbers, block bots, and force buyers into multi-day email threads just to price LTL freight on a self-dumping hopper or spill pallet.

Oakspan Supply's MCP server lets AI agents, engineers, EHS leads, lab managers, and procurement workflows run deterministic compliance/sizing calculations with live matching SKUs, search 214,000+ MRO SKUs, calculate **landed cost (merchandise + UPS parcel or LTL freight)**, and generate a **3-day locked-price Shopify payment link or formal RFQ** in a single conversation.

---

## Connect in 10 Seconds

### Claude Code
```bash
claude mcp add --transport http oakspan-supply https://www.oakspansupply.com/mcp/
```

### Cursor (`.cursor/mcp.json`)
```json
{
  "mcpServers": {
    "oakspan-supply": {
      "url": "https://www.oakspansupply.com/mcp/"
    }
  }
}
```

### Claude Desktop / ChatGPT Remote MCP Connector
Add a Remote MCP Server / Custom Connector with:
- **Name:** `Oakspan Supply`
- **Server URL:** `https://www.oakspansupply.com/mcp/`
- **Authentication:** None

---

## Tools (19 — 17 Read-Only, 2 Action)

### Procurement, Landed Freight & Guides (7)

| Tool | Read-Only | What It Does |
|---|---|---|
| `search_industrial_parts` | Yes | Search 214,000+ industrial MRO, material handling, labware, cleanroom, and safety SKUs by keyword, brand, GTIN, or MPN. |
| `get_part_details` | Yes | Full specs, pack/order minimums, volume price breaks, LTL dimensions/freight class, dated maker lead-time notes, and sibling sizes. |
| `estimate_landed_cost` | Yes | Price a 1–25 line BOM delivered to any lower-48 US ZIP with live UPS parcel + LTL truck freight (commercial dock, liftgate, or residential). |
| `create_checkout_link` | No | Generate a 3-day locked-price hosted Shopify payment link with street-to-ZIP validation and freight verification. Never touches card numbers. |
| `submit_rfq` | No | Submit a formal BOM, bulk, limited-access, or PO quote request directly to Oakspan's quotes desk (`quotes@oakspansupply.com`). |
| `get_technical_guide` | Yes | Look up Oakspan's primary-source technical sizing & compliance guides (fall protection, LOTO, welding gas, torque, 10,000 PSI hydraulics, drums, IBC tote valves, hoppers, dock plates, gloves, UN markings, wheel chocks). |
| `get_store_policies` | Yes | Exact shipping, returns, ordering, tax-exemption, and terms-of-sale policies. |

### Deterministic Engineering, Compliance & Packaging Tools (12)

| Tool | Read-Only | What It Does |
|---|---|---|
| `calculate_secondary_containment` | Yes | Compute EPA RCRA 40 CFR 264.175 & SPCC 40 CFR 112.8 minimum sump gallons for drums, pails, and IBC totes (+ outdoor rainfall freeboard) and return matching Eagle spill pallet SKUs. |
| `calculate_nmfc_freight_class` | Yes | Compute PCF density, NMFC 2026 13-tier freight class (Sub 1–13, Dockets 2025-1 through 2026-2), 48×40 pallet sizing, and parcel-vs-LTL thresholds. |
| `decode_un_packaging` | Yes | Decode DOT 49 CFR 178.503 / 178.703 UN drum, jerrican, 4G box, and 31HA1 composite IBC markings. |
| `size_dock_plate_or_board` | Yes | Size aluminum dock plates vs. curbed forklift dock boards (OSHA 1910.26 / Vestil 3× & 4× capacity rules, height differential grade limits) and match live-priced Vestil SKUs. |
| `select_cleanroom_wipes` | Yes | Match ISO 14644-1 Class 3–8 cleanrooms, USP 797 sterile suites, and ESD benches to particle limits, gowning checklists, Berkshire wipes, and TrippNT dispensers. |
| `calculate_fall_clearance` | Yes | Compute minimum vertical fall clearance under OSHA 1910.140 / 1926.502 and ANSI/ASSP Z359.14-2021 (shock lanyards, Class 1 overhead SRLs, Class 2 leading-edge SRL-LEs). |
| `calculate_torque_correction` | Yes | Compute crowfoot extension torque wrench dial settings, effective lever ratios, ASME B107.300 square-drive sizing, and live matching torque wrench/crowfoot SKUs. |
| `calculate_hydraulic_cylinder` | Yes | Size 10,000 PSI Enerpac-class hydraulic cylinders under ASME B30.1 (80% working load ceiling), operating PSI/bar, oil displacement, and 1.2× pump reservoir minimums. |
| `build_loto_kit` | Yes | Build an OSHA 29 CFR 1910.147 / ANSI Z244.1 lockout/tagout padlock, 6-hole hasp, group lockbox, and danger tag BOM with live matching Oakspan LOTO SKUs. |
| `select_welding_gas_equipment` | Yes | Match MIG, TIG, or oxy-fuel welding setups to CGA V-1 cylinder valve fittings, hose grades, AWS wire/tungsten sizes, OSHA 1910.253 acetylene limits, WP-series TIG torches, and live matching Oakspan SKUs. |
| `calculate_chemical_dosing` | Yes | Size water/wastewater chemical metering pumps (GPH, GPD, mL/min, lb/day active) via AWWA/WEF mass balance, 55-gal drum & 275-gal IBC tote runtime days, calibration columns, and wetted materials. |
| `match_packaging_compatibility` | Yes | Match HDPE bottles, amber glass UN 4G kits, F-style cans, UN pails, jerricans, carboys, 55-gal drums, and IBC totes to exact neck finishes, closures, shipping cartons, spec sheets, and SVG blueprints. |

### Resources (5) & Prompts (2)
- **Resources:** `oakspan://policies/shipping`, `oakspan://policies/returns`, `oakspan://policies/terms`, `oakspan://policies/help`, `oakspan://catalog/categories`
- **Prompts:** `price_bom_to_zip`, `source_industrial_part`

---

## Quick `curl` Example

```bash
# 1. List available tools (19)
curl -sS -X POST https://www.oakspansupply.com/mcp/ \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}' | jq '.result.tools[].name'

# 2. Match 38-400 gallon HDPE bottle closures, cartons & SVG blueprints
curl -sS -X POST https://www.oakspansupply.com/mcp/ \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"match_packaging_compatibility","arguments":{"query":"38-400"}}}' | jq '.result.structuredContent'

# 3. Calculate landed LTL freight to Austin, TX (78758)
curl -sS -X POST https://www.oakspansupply.com/mcp/ \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"estimate_landed_cost","arguments":{"lines":[{"sku":"OKS-HOP-VF-D-75-LD","qty":1}],"zip":"78758"}}}' | jq '.result.structuredContent'
```

Run the full end-to-end live check:
```bash
bash examples/smoke-test.sh
```

---

## Support & Formal Quotes

- **Web:** https://www.oakspansupply.com
- **Quotes Desk:** quotes@oakspansupply.com
- **Phone:** (737) 377-6694 (Austin / Taylor, TX)
- **License:** MIT (documentation and examples in this repository)
