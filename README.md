# AI Agent Flow 

## Repository Overview

This repository contains design documents and diagrams describing Agent + Skill architectures for MCP (Model Control Plane) and CLI-driven operational flows. The materials explain component responsibilities, data/control flow, and recommended safety controls for operating LLM-driven automation in sensitive environments.

## Contents
- **[ai-agent-flow-cli-skill.md](ai-agent-flow-cli-skill.md#L1)**: CLI + Skill end-to-end flow. Describes how `Skill` injects safety constraints, generates standardized Shell scripts, routes commands through a CLI security gateway, and runs commands in isolated sandboxes. Includes a Mermaid flow and component responsibility table.
- **[ai-agent-flow-mcp-skill.md](ai-agent-flow-mcp-skill.md#L1)**: MCP + Skill flow focused on tool/permission governance. Explains how `Skill` constrains tool calls, standardizes MCP protocol usage, and performs data sanitization and policy enforcement for regulated scenarios.
- **[ai-agent-flow-mcp.md](ai-agent-flow-mcp.md#L1)**: MCP Agent runtime flow and lifecycle. Covers initialization, capability discovery, JSON-RPC interaction patterns, and secure execution boundaries for MCP Clients and Servers.
- **docs/**: Diagram assets referenced by the docs (Mermaid renders and PNGs). Preview images include `cli-skill-flow.png`, `mcp-skill-flow.png`, and MCP flow diagrams.

## How to use
- Render the Markdown files in any Markdown viewer that supports images and Mermaid diagrams. The docs are written to include both Mermaid placeholders and PNG assets in `docs/` for environments without Mermaid rendering.
- Review the safety sections before using any automation that executes generated commands. The documents explain multi-layer controls (pre-injection, audit gateway, sandboxing, and post-execution self-healing).

## Suggested next steps
- Convert key Mermaid diagrams to live renders (if your viewer supports Mermaid).
- Add example `Skill` prompt templates and CI-safe shell script templates to the `examples/` folder.
- Add a short CONTRIBUTING.md describing how to propose changes to architecture and diagrams.

If you want, I can:
- generate an English/Chinese bilingual summary, or
- add an `examples/` folder with runnable templates and tests.
