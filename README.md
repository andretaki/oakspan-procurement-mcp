# Oakspan Supply — Public Industrial Procurement MCP Server

[![Oakspan Supply MCP Server](https://glama.ai/mcp/servers/andretaki/oakspan-procurement-mcp/badges/score.svg)](https://glama.ai/mcp/servers/andretaki/oakspan-procurement-mcp) [![Oakspan Supply MCP Connector](https://glama.ai/mcp/connectors/io.github.andretaki/oakspan-procurement-mcp/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.andretaki/oakspan-procurement-mcp)

**Endpoint:** `https://www.oakspansupply.com/mcp/`  
**Direct JSON Part Lookup:** `GET https://www.oakspansupply.com/mcp/part/OKS-LBW-BP-4030.json`  
**Developer Docs:** `https://www.oakspansupply.com/developers/`  
**MCP Discovery Card:** `https://www.oakspansupply.com/.well-known/mcp/server-card.json`  
**Google A2A Agent Card:** `https://www.oakspansupply.com/.well-known/agent-card.json`  
**Google UCP Manifest:** `https://www.oakspansupply.com/.well-known/ucp.json` (alias `/.well-known/ucp`)  
**OpenAPI 3.1 Spec:** `https://www.oakspansupply.com/.well-known/openapi.json`  
**Version:** `3.9.0`  
**Transport:** Stateless Streamable HTTP (JSON-RPC 2.0, MCP `2025-06-18` / `2025-03-26` / `2024-11-05`) or local stdio proxy (`npx -y @oakspansupply/mcp`)  
**Authentication:** None required (rate-limited public endpoint)

## What It Exposes

**55 tools (53 read-only, 2 action)**, **6 MCP resources**, and **2 prompts** backed by Oakspan Supply's live production pricing, UPS parcel, LTL freight, Shopify draft-order checkout stack, Distribution Catalog API, primary freight benchmarks, and 39 deterministic engineering, lab, compliance & packaging tools:

### Procurement, BOM Pricing, Cross-Reference, Compliance & Guides (10)

| Tool | Read-Only | Purpose |
|---|---|---|
| `search_industrial_parts` | Yes | Search 224,000+ industrial MRO, material handling, labware, cleanroom, and safety SKUs by keyword, brand, GTIN, or MPN. |
| `get_part_details` | Yes | Full specs, pack/order minimums, volume breaks, LTL dimensions/freight class, dated maker lead-time notes, non-returnable notices, and sibling sizes. |
| `parse_and_price_bom` | Yes | Parse a messy multi-line plain-text, bulleted, or CSV Bill of Materials (up to 25 lines), normalize SKUs/MPNs/pack units, and compute landed UPS + LTL cost to any 5-digit lower-48 US ZIP in one call. |
| `find_direct_equivalent` | Yes | Match competitor catalog descriptions or specs to direct-maker Oakspan Supply SKUs with spec-overlap confidence, pack UOM, pricing, and spec-sheet verification notice. |
| `get_vendor_compliance_packet` | Yes | Machine-readable Oakspan Supply LLC procurement credentials in one call: CAGE `281U1`, D-U-N-S `150054135`, P-Card/ACH/Wire/Net 30 terms, tax exemption, W-9/COI availability, and category return rules. |
| `estimate_landed_cost` | Yes | Price a 1–25 line BOM delivered to any lower-48 US ZIP with live UPS parcel + LTL truck freight (dock, liftgate, or residential). |
| `create_checkout_link` | No | Generate a 3-day locked-price hosted Shopify payment link (validates street-to-ZIP via UPS, enforces `no_return_ack` on non-returnable special orders, and checks freight). Never touches card numbers. |
| `submit_rfq` | No | Submit a formal BOM/bulk/limited-access/PO quote request directly to `quotes@oakspansupply.com` (PCI-redacted). |
| `get_technical_guide` | Yes | Look up Oakspan's 48 primary-source technical industrial & lab guides. |
| `get_store_policies` | Yes | Exact shipping, returns, ordering, tax-exemption, and terms-of-sale policies. |

### Deterministic Engineering, Lab, Compliance & Packaging Tools (39)

| Tool | Read-Only | Purpose |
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
| `calculate_chemical_dosing` | Yes | Size water/wastewater chemical metering pumps (GPH, GPD, mL/min, lb/day active) via AWWA/WEF mass balance, 55-gal drum & 275-gal tote runtime days, calibration columns, and wetted materials. |
| `match_packaging_compatibility` | Yes | Match HDPE bottles, amber glass UN 4G kits, F-style cans, UN pails, jerricans, carboys, 55-gal drums, and IBC totes to exact neck finishes, closures, shipping cartons, spec sheets, and SVG blueprints. |
| `size_syringe_or_peristaltic_pump` | Yes | Calculate syringe plunger speed, runtime until empty, and flow rates (uL/hr to mL/min) and match live-priced New Era Pump Systems syringe and peristaltic pumps. |
| `size_5s_floor_marking` | Yes | Estimate warehouse aisle tape roll packs and exact 5S L-corner, T-shape, and X-shape counts for pallet-bay grids with live Ergomat DuraStripe and LeanStripe SKUs. |
| `select_ergonomic_or_cleanroom_mat` | Yes | Match ISO Class 5 cleanrooms, ESD benches, food/pharma washdown, welding cells, and wet drainage floors to Ergomat mat compounds, total coverage sq ft, and ESD grounding cords. |
| `select_lab_pipette_tips_or_pcr` | Yes | Match Rainin LTS and universal pipettors, 0.2 to 50 mL centrifuge tubes, 96/384-well PCR plates, and 10 to 18 mm safety caps to Bio Plas labware with monthly pack estimates. |
| `select_martor_safety_knife` | Yes | Match pallet wrap, cartons, sacks, cleanroom film, and food/pharma MDP zones to card-payable MARTOR SECUMAX, SECUPRO, and SECUNORM knives, factory blade packs, and Safebox disposal. |
| `select_chemical_lab_tubing` | Yes | Match acids, solvents, fuels, USP Class VI peristaltic pumps, washdown, and vacuum duty to NewAge Industries PTFE, PFA, FEP, Viton, platinum silicone, PVC, fittings, and Oetiker clamps. |
| `select_lift_table_or_gantry_crane` | Yes | Size rated working load capacity with 25% safety headroom and match Vestil hydraulic & air-bag scissor lift tables, elevating lift carts, stackers, and steel or aluminum gantry cranes. |
| `select_forklift_attachment` | Yes | Check the OSHA 150% maximum fork extension rule and match Vestil loop & pin fork extensions, Lift Master telescoping/orbiting/high-rise booms, lifting beams, drum/reel forks, forged forks, and poly blade protectors. |
| `select_industrial_ladder_or_step_stand` | Yes | Size OSHA 1910.23 / ANSI A14.7 platform height, step count, guardrails, and step-locks across 546 Vestil rolling warehouse ladders, FDA mobile ladders, crossovers, mezzanine stairs, dock ladders, and stainless work stands. |
| `select_drum_or_cylinder_handling` | Yes | Calculate filled 55-gallon chemical drum gross weight from specific gravity, check OSHA 1910.253 oxygen/fuel fire-barrier rules, and match 454 Vestil drum dumpers, forklift grippers, hoist rotators, cylinder cages, and torch carts. |
| `select_lab_cart_or_cleanroom_storage` | Yes | Match wet labs, clinical suites, fume hoods, cleanrooms, and ESD benches to 412 TrippNT HDPE mobile carts, LabFit base & sink cabinets, glove dispensers, and 18 Ergomat ErgoPerfect ESD/cleanroom chairs. |
| `select_guardrail_or_bollard` | Yes | Estimate modular 10 ft steel guard rail sections, posts, and concrete anchors, check 4 ft bollard spacing and OSHA 1910.29 swing gates, and match 1,145 live Vestil & Ergomat safety barrier SKUs. |
| `select_cart_or_caster_truck` | Yes | Size 4-caster trucks with the 3-wheel load rule, match wheel compounds by floor surface, and compare 469 Vestil platform trucks, stockpickers, A-frame carts, dollies, and TrippNT HDPE lab carts. |
| `select_industrial_racking_or_storage` | Yes | Size cantilever upright spacing and per-arm capacity for pipe, bar stock, and tubing, plan pallet rack wire decking and back guards, and match 424 live Vestil racking and aluminum/wire pallet SKUs. |
| `size_self_dumping_hopper` | Yes | Compute filled scrap weight from bulk density and cubic yards, size Light/Medium/Heavy Duty steel hopper gauges and forklift capacity, and compare 220 Vestil D-Series and H-Series hoppers. |
| `select_warehouse_workstation_or_scale` | Yes | Apply the 3-roller gravity conveyor spacing rule, size 66 lb to 10,000 lb digital pallet and bench scales, and match 265 live Vestil conveyors, workbenches, post tables, hose reels, and heaters. |
| `calculate_pallet_wrap_and_strapping` | Yes | Estimate monthly stretch film rolls, evaluate hand vs. powered turntable stretch wrapper ROI (15+ pallets/day), and size poly, PET, or steel strapping coils, tensioners, carts, and MARTOR film cutters. |
| `calculate_silt_fence_and_utility_marking` | Yes | Estimate 100 ft silt fence rolls, DOT 14-ga wire-backed fence, hardwood stakes or steel T-posts, erosion blankets, and APWA detectable underground utility tape and wire marking flags across 1,446 Mutual Industries SKUs. |
| `select_industrial_shelving_or_security_cage` | Yes | Match 2-, 3-, and 4-sided welded wire security and driver cages, 304 stainless steel cleanroom shelving, HDPE bulk racks, and 8,000 lb welded steel workbenches from live Vestil SKUs. |
| `select_hand_truck_or_appliance_dolly` | Yes | Estimate 45° operator handle effort and balance angle, choose pneumatic vs. hard-rubber wheels, and match 65 live Vestil aluminum, convertible, nylon, and 1,200 lb appliance hand trucks. |
| `select_industrial_label_roll` | Yes | Compare direct thermal, thermal transfer, and full-color OSHA GHS gloss BOPP inkjet rolls, size 1 in vs. 3 in cores and monthly roll counts, and match DOT Class 3/8 labels and placards. |
| `calculate_spill_absorbent_plan` | Yes | Calculate full-pallet orders of Spill Wrangler USDA Certified Biobased cellulose floor dry (SW0030 66 × 30 lb vs. SW0015 100 × 15 lb) and compare 2,000 lb supersacks. |
| `select_ibc_tote_valve_or_dispensing` | Yes | Identify 2 in Buttress vs. 2 in NPS vs. S60×6 IBC tote discharge threads, choose 50- or 80-mesh Banjo strainer screens, and match live Banjo valves, drum siphon pumps, and Rieke spouts. |
| `select_waste_tilt_truck_or_sweeper` | Yes | Size 1/2 and 1 cu yd Light, Medium, and Heavy Duty plastic tilt trucks (450–2,100 lb), 18–36 in magnetic nail sweepers, cordless push brush sweepers, and 55-gal drum covers across 103 Vestil SKUs. |
| `select_traffic_speed_bump_or_cable_protector` | Yes | Calculate 6 ft rubber speed bumps and end caps (concrete vs. asphalt anchors), 9 ft 40,000 lb speed humps, cable crossovers, parking stops, and Ergomat forklift LED warnings across 287 live SKUs. |
| `size_gas_cylinder_storage_or_cart` | Yes | Check OSHA 1910.253 / NFPA 55 oxygen/fuel 20 ft separation and 1/2-hr firewall barrier rules and size torch carts, lab brackets, lockable cages, and LP exchange cabinets across 74 live Vestil SKUs. |
| `calculate_ppe_and_nrr_compliance` | Yes | Compute OSHA 1910.95 NRR hearing derating ((NRR - 7) / 2 and dual-protection +5 dB with >90 dBA PEL hold), ANSI/ISEA 107 hi-vis vests, ANSI/ISEA 105 cut levels A1–A9, and Z87.1+ eyewear. |

## Connect in 10 Seconds

### Claude Code
```bash
claude mcp add --transport http oakspan-supply https://www.oakspansupply.com/mcp/
```

### Stdio Proxy (Claude Desktop / Windsurf / Codex)
```json
{
  "mcpServers": {
    "oakspan-supply": {
      "command": "npx",
      "args": ["-y", "@oakspansupply/mcp"]
    }
  }
}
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

### ChatGPT Custom GPT / OpenAPI Import
Import `https://www.oakspansupply.com/.well-known/openapi.json` directly as an OpenAPI 3.1 Action schema.

### Claude Desktop / ChatGPT Remote MCP Connector
Add a Remote MCP Server / Custom Connector with:
- **Name:** `Oakspan Supply`
- **Server URL:** `https://www.oakspansupply.com/mcp/`
- **Authentication:** None

### Quick `curl` Smoke Test
```bash
# 1. Server discovery cards (MCP, A2A, UCP, OpenAPI)
curl -s https://www.oakspansupply.com/.well-known/mcp/server-card.json | jq .
curl -s https://www.oakspansupply.com/.well-known/agent-card.json | jq .
curl -s https://www.oakspansupply.com/.well-known/ucp.json | jq .

# 2. Lightweight REST JSON product lookup (no JSON-RPC needed)
curl -s "https://www.oakspansupply.com/mcp/part/OKS-LBW-BP-4030.json" | jq .

# 3. List all 55 MCP tools
curl -s -X POST https://www.oakspansupply.com/mcp/ \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}' | jq '.result.tools[].name'

# 4. Parse messy BOM & price landed UPS + LTL to Austin, TX (78712)
curl -s -X POST https://www.oakspansupply.com/mcp/ \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"parse_and_price_bom","arguments":{"bom_text":"5x OKS-LBW-BP-4030\n2 NE-1000-US","zip":"78712"}}}' | jq '.result.structuredContent'
```

## Registry & Directory Publishing

- **Public Repo:** `https://github.com/andretaki/oakspan-procurement-mcp`
- **Official MCP Registry:** `io.github.andretaki/oakspan-procurement-mcp` (published via GitHub Actions `publish-mcp.yml`, schema `2025-12-11`)
- **Directories:** Glama (`https://glama.ai/mcp/servers/@andretaki/oakspan-procurement-mcp`), Serverdex (`https://serverdex.io/server/io-github-andretaki-oakspan-procurement-mcp`), Smithery (`https://smithery.ai/new`)

## Infrastructure Partners

[![Powered by E2B](https://img.shields.io/badge/Sandboxes%20Powered%20by-E2B-FF8800?style=flat-square)](https://e2b.dev)
[![Search by Algolia](https://img.shields.io/badge/Search%20Powered%20by-Algolia-003DFF?style=flat-square)](https://www.algolia.com)
