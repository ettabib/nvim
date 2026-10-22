-- Comment-tag snippets for C++ (loaded by luasnip.loaders.from_lua).
local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local fmt = require("luasnip.extras.fmt").fmt

return {
  s("todo", fmt("// TODO: {}", { i(1, "description") })),
  s("fixme", fmt("// FIXME: {}", { i(1, "description") })),
  s("perf", fmt("// PERF: {}", { i(1, "description") })),
  s("safety", fmt("// SAFETY: {}", { i(1, "description") })),
}
