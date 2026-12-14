return {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--function-arg-placeholders",
    "--pch-storage=memory",
    "--malloc-trim",
    "--offset-encoding=utf-16",
    "-j=8",
  },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
  root_markers = {
    "compile_commands.json",
    "compile_flags.txt",
    ".clangd",
    "CMakePresets.json",
    "CMakeLists.txt",
    ".git",
  },
  capabilities = {
    offsetEncoding = { "utf-16" },
    textDocument = {
      completion = {
        editsNearCursor = true,
      },
    },
  },
}
