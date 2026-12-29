#!/usr/bin/env node
// Zero-dependency stdio-to-Streamable-HTTP proxy for Oakspan Supply's public Procurement MCP server.
// Usage:
//   npx -y @oakspansupply/mcp
// Optional env:
//   OAKSPAN_MCP_URL=https://www.oakspansupply.com/mcp/
//   OAKSPAN_MCP_PROTOCOL_VERSION=2025-06-18

import readline from 'node:readline';

export const DEFAULT_ENDPOINT = 'https://www.oakspansupply.com/mcp/';
export const DEFAULT_PROTOCOL = '2025-06-18';
const TIMEOUT_MS = 60_000;

/** Forward one raw JSON-RPC line to the Streamable HTTP MCP endpoint. Returns serialized response line or null (for 202 notifications). */
export async function forwardRpcLine(line, {
  endpoint = process.env.OAKSPAN_MCP_URL || DEFAULT_ENDPOINT,
  protocolVersion = process.env.OAKSPAN_MCP_PROTOCOL_VERSION || DEFAULT_PROTOCOL,
  fetchImpl = globalThis.fetch,
} = {}) {
  const trimmed = String(line ?? '').trim();
  if (!trimmed) return null;

  let parsed;
  try {
    parsed = JSON.parse(trimmed);
  } catch {
    return JSON.stringify({
      jsonrpc: '2.0',
      id: null,
      error: { code: -32700, message: 'Parse error: invalid JSON on stdin.' },
    });
  }

  const reqId = parsed && typeof parsed === 'object' && !Array.isArray(parsed) && Object.hasOwn(parsed, 'id')
    ? parsed.id
    : null;
  const isNotification = parsed && typeof parsed === 'object' && !Array.isArray(parsed) && !Object.hasOwn(parsed, 'id');

  try {
    const res = await fetchImpl(endpoint, {
      method: 'POST',
      headers: {
        'content-type': 'application/json',
        accept: 'application/json',
        'mcp-protocol-version': protocolVersion,
        'user-agent': 'oakspan-mcp-stdio-proxy/3.8.0',
      },
      body: trimmed,
      signal: AbortSignal.timeout(TIMEOUT_MS),
    });

    if (res.status === 202 || res.status === 204) return null;
    const text = await res.text();
    if (!text.trim()) {
      if (isNotification) return null;
      return JSON.stringify({
        jsonrpc: '2.0',
        id: reqId,
        error: { code: -32000, message: `Upstream MCP endpoint returned empty HTTP ${res.status}.` },
      });
    }
    try {
      // Normalize single-line NDJSON output for strict stdio MCP hosts
      return JSON.stringify(JSON.parse(text));
    } catch {
      if (isNotification) return null;
      return JSON.stringify({
        jsonrpc: '2.0',
        id: reqId,
        error: { code: -32000, message: `Upstream MCP endpoint returned non-JSON HTTP ${res.status}.` },
      });
    }
  } catch (e) {
    if (isNotification) return null;
    return JSON.stringify({
      jsonrpc: '2.0',
      id: reqId,
      error: { code: -32000, message: `Could not reach Oakspan MCP endpoint: ${e?.message ?? e}` },
    });
  }
}

export function runStdioProxy({
  input = process.stdin,
  output = process.stdout,
  endpoint = process.env.OAKSPAN_MCP_URL || DEFAULT_ENDPOINT,
  protocolVersion = process.env.OAKSPAN_MCP_PROTOCOL_VERSION || DEFAULT_PROTOCOL,
  fetchImpl = globalThis.fetch,
} = {}) {
  const rl = readline.createInterface({ input, crlfDelay: Infinity });
  const pending = [];
  rl.on('line', (line) => {
    const job = forwardRpcLine(line, { endpoint, protocolVersion, fetchImpl }).then((reply) => {
      if (reply !== null) output.write(`${reply}\n`);
    });
    pending.push(job);
  });
  return new Promise((resolve) => {
    rl.on('close', () => Promise.allSettled(pending).then(resolve));
  });
}

const isCli = process.argv[1] && import.meta.url.endsWith(process.argv[1].replace(/\\/g, '/'));
if (isCli) {
  runStdioProxy();
}
