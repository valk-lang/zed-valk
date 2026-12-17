# Valk for Zed

[Valk](https://valk-lang.dev) language support for the [Zed](https://zed.dev) editor.

## Features

- Syntax highlighting, bracket matching, indentation, and symbol outline via [tree-sitter-valk](https://github.com/valk-lang/tree-sitter-valk)
- Diagnostics, hover, go-to-definition, completion, inlay hints, formatting, rename, and quick-fixes via `valk lsp`

## Prerequisites

Install the `valk` compiler and ensure it is in your `PATH`, or configure the binary path in Zed's `settings.json`:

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

## Installing as a Dev Extension

1. Clone this repository.
2. In Zed, open **Extensions** (`Cmd+Shift+X` / `Ctrl+Shift+X`).
3. Click **Install Dev Extension** and select the cloned `zed-valk` directory.
