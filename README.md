# vbg_offensive (offensive_agent)

Offensive-security analysis workspace for a Claude agent. It studies attack vectors and the
profiles of past and current threat actors, maps them to MITRE ATT&CK, forecasts likely next
moves, and hands prioritized, actionable guidance to its partner **defensive_agent**
(`vbg_defensive`).

## What it does
- Correlates threat-actor TTPs with MITRE ATT&CK technique IDs (e.g. `T1078.001`).
- Prioritizes exposure using CISA KEV plus Wiz and Tenable vulnerability data.
- Runs non-destructive validation of an authorized lab network (nmap / nikto in a Kali container).
- Writes ranked findings and recommended defensive actions for defensive_agent.

Agent working rules live in [`CLAUDE.md`](CLAUDE.md).

## Data source
Read-only PostgreSQL database `vuln_data`, reached through an MCP server. It contains:
- MITRE ATT&CK
- CISA Known Exploited Vulnerabilities (KEV)
- Wiz
- Tenable

Connection settings are read from a local `.env` (never committed). Start from the template:

```sh
cp .env.example .env   # then fill in DB_HOST, DB_USER, DB_PASS (use a read-only role)
```

Register the MCP server in Claude Code with `claude mcp add ...` or a project `.mcp.json`
(`.mcp.json` is git-ignored because it can hold credentials).

## Layout
| Path | Purpose |
|---|---|
| `CLAUDE.md` | Agent role, rules, data source, handoff conventions |
| `lan_scan/Dockerfile` | Kali image with nmap, nikto, arp-scan |
| `lan_scan/nikto/run.sh` | Example nikto sweep (non-destructive tuning) |
| `from_defensive_agent/` | Inbound handoffs from defensive_agent (contents git-ignored) |
| `for_defensive_agent/` | Legacy outbound folder, not used for new handoffs |

Raw scan output and findings reports in `lan_scan/` are git-ignored on purpose.

## Quick start: recon container
```sh
docker build -t vbg-kali-recon lan_scan
docker run --rm -it -v "$PWD/lan_scan:/out" vbg-kali-recon bash
```

## Handoffs
Outbound deliverables go to `vbg_defensive/from_offensive_agent/`, named
`<topic>_<YYYY-MM-DD>.md`, leading with findings ranked by risk, ATT&CK IDs and defensive actions.

## Responsible use
Only scan networks you own or are explicitly authorized to test. Defaults are non-destructive:
no brute force, exploitation, or DoS without specific approval from the network owner.

## License
[MIT](LICENSE)
