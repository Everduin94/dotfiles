-- Cooklang LSP (cookf lsp, from the local CookCLI fork). It needs to run from
-- the recipe collection root, so the markers are the collection's own config
-- plus the usual vcs fallback.
return {
  cmd = { "cookf", "lsp" },
  filetypes = { "cooklang" },
  root_markers = { "config/aisle.conf", "config/pantry.conf", ".git" },
}
