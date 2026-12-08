return {
  "sudo-tee/opencode.nvim",
  cmd = { "Opencode" },
  keys = {
    { "<leader>oo", "<cmd>Opencode<cr>", desc = "OpenCode toggle" },
    { "<leader>on", "<cmd>Opencode session new<cr>", desc = "OpenCode new chat" },
  },
  dependencies = {
    {
      "MeanderingProgrammer/render-markdown.nvim",
      opts = {
        anti_conceal = { enabled = false },
        file_types = { "markdown", "opencode_output" },
      },
      ft = { "markdown", "opencode_output" },
    },
  },
  init = function()
    if vim.fn.executable("opencode") == 0 then
      local dir = vim.fs.joinpath(vim.env.HOME, ".opencode", "bin")
      if vim.fn.executable(vim.fs.joinpath(dir, "opencode")) == 1 then
        vim.env.PATH = dir .. ":" .. vim.env.PATH
      end
    end
  end,
  opts = {},
}
