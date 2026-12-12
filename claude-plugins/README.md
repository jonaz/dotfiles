# Claude Code plugins

A local marketplace (`jonaz-dotfiles`), registered by `install`.

## ts7-lsp

Replaces the official `typescript-lsp` plugin. That one runs `typescript-language-server`, which needs
`typescript/lib/tsserver.js`; TypeScript 7 (the native compiler) has none, so it silently falls back to
another TypeScript and reports errors that are not there.

`bin/ts7-lsp` picks the server like `nvim/lua/config.lua`: the project's own `tsc --lsp --stdio` when the
workspace, or a directory right under it, has a TypeScript without `tsserver.js`, and
`typescript-language-server --stdio` otherwise. `tsc --lsp` only answers pull diagnostics, so the script
asks for a file's diagnostics after each change and passes them on as `publishDiagnostics`.

`install` links `bin/ts7-lsp` into `~/bin` (the plugin runs it from `PATH`), adds this marketplace,
installs the plugin and disables `typescript-lsp@claude-plugins-official`.
