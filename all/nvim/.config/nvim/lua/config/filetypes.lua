-- Cooklang: recipes are `.cook`, meal plans/sets are `.menu`. Both are the
-- same language as far as highlighting and the LSP are concerned.
vim.filetype.add({
  extension = {
    cook = "cooklang",
    menu = "cooklang",
  },
})
