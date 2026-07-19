# Contributing

Thank you for contributing to this repository. This document describes the preferred workflow for edits, diagram updates, and documentation improvements.

1. Fork the repository and create a feature branch named `fix/summary` or `feat/examples`.
2. Keep changes focused and small; one concern per PR.
3. Documentation style:
   - Use clear headings and English + Chinese summaries where helpful.
   - Wrap symbols in backticks (e.g., `Skill`, `LLM`).
   - Include a short rationale for architecture changes.
4. Diagrams:
   - Keep Mermaid source inline in Markdown when possible.
   - Export updated PNGs to `docs/` with the same basename as the Mermaid block.
   - When updating a diagram, include both the Mermaid block and the exported PNG.
5. Examples and templates:
   - Add runnable examples under `examples/` with a README explaining how to run safely.
6. PR checklist:
   - Update `CHANGELOG.md` with a one-line summary.
   - Ensure images referenced in Markdown exist in `docs/`.
   - Run a Markdown linter or basic spellcheck.

If you're unsure about a change, open an issue first to discuss the proposal.
