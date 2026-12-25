# Valk for Zed

Official Valk language support for the Zed editor — Tree-sitter syntax highlighting, symbol outlines, and `valk lsp` integration.

**[Valk Language](https://valk-lang.dev) · [Zed Editor](https://zed.dev) · [tree-sitter-valk](https://github.com/valk-lang/tree-sitter-valk)**

## Features

- **Tree-sitter syntax & structure** — Syntax highlighting, bracket matching, indentation, and symbol outline via [tree-sitter-valk](https://github.com/valk-lang/tree-sitter-valk).
- **Language server (`valk lsp`)** — Diagnostics, hover, go-to-definition, completion, inlay hints, formatting, rename, and quick-fixes.

## Prerequisites

Install the [`valk`](https://valk-lang.dev) compiler and ensure it is in your `PATH`, or configure the binary path in Zed's `settings.json`:

```json
{
  "lsp": {
    "valk": {
      "binary": {
        "path": "/path/to/valk",
        "arguments": ["lsp", "run"]
      }
    }
  }
}
```

## Install

### From Zed Extensions

1. In Zed, open **Extensions** (`Cmd+Shift+X` / `Ctrl+Shift+X`).
2. Search for **Valk** and click **Install**.

### As a Dev Extension

1. Clone this repository.
2. In Zed, open **Extensions** (`Cmd+Shift+X` / `Ctrl+Shift+X`).
3. Click **Install Dev Extension** and select the cloned `zed-valk` directory.

## Development

- [`extension.toml`](extension.toml) — Extension manifest, grammar revision, and language server registration.
- [`src/lib.rs`](src/lib.rs) — Zed extension entrypoint (`zed_extension_api`) resolving `valk lsp run`.
- [`languages/valk/`](languages/valk/) — Language config and Tree-sitter queries (`highlights.scm`, `brackets.scm`, `indents.scm`, `outline.scm`).

Zed compiles the WebAssembly extension automatically when loaded via **Install Dev Extension**.

## License

[MIT](LICENSE).
