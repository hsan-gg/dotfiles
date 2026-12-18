local keymap = vim.keymap.set

vim.g.mapleader = " "

local function build_cmds()
  local f   = vim.fn.shellescape(vim.fn.expand("%:p"))
  local out = vim.fn.shellescape(vim.fn.expand("%:p:r")) -- binary: same name, no extension
  local ft  = vim.bo.filetype
  local compile, run

  if ft == "c" then
    compile = "gcc -O2 -Wall -o " .. out .. " " .. f
    run = out
  elseif ft == "cpp" then
    compile = "g++ -std=c++20 -O2 -Wall -o " .. out .. " " .. f
    run = out
  elseif ft == "rust" then
    local root = vim.fs.root(0, "Cargo.toml")
    if root then
      local manifest = vim.fn.shellescape(root .. "/Cargo.toml")
      compile = "cargo build -q --manifest-path " .. manifest
      run = "cargo run -q --manifest-path " .. manifest
    else
      compile = "rustc -O -o " .. out .. " " .. f
      run = out
    end
  elseif ft == "python" then
    run = "python3 " .. f
  end

  return compile, run
end

local function exec_in_terminal(cmd)
  vim.cmd("write")
  vim.cmd("botright 12split")
  vim.cmd("terminal " .. cmd)
  vim.cmd("startinsert")
end

-- Compile + run
keymap("n", "<leader>r", function()
  local compile, run = build_cmds()
  if not run then
    return vim.notify("No runner for filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
  end
  exec_in_terminal(compile and (compile .. " && " .. run) or run)
end, { desc = "Compile and run" })

-- Compile + run with input.txt as stdin
keymap("n", "<leader>ri", function()
  local compile, run = build_cmds()
  if not run then
    return vim.notify("No runner for filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
  end
  exec_in_terminal((compile and (compile .. " && ") or "") .. run .. " < input.txt")
end, { desc = "Compile and run with input.txt" })

-- cargo run --release (cargo projects only)
keymap("n", "<leader>R", function()
  local root = vim.fs.root(0, "Cargo.toml")
  if not root then
    return vim.notify("Not in a cargo project", vim.log.levels.WARN)
  end
  exec_in_terminal("cargo run -q --release --manifest-path " .. vim.fn.shellescape(root .. "/Cargo.toml"))
end, { desc = "Cargo run --release" })

-- cargo test (all, or filtered by the word under the cursor)
local function cargo_test(filter)
  local root = vim.fs.root(0, "Cargo.toml")
  if not root then
    return vim.notify("Not in a cargo project", vim.log.levels.WARN)
  end
  local cmd = "cargo test --manifest-path " .. vim.fn.shellescape(root .. "/Cargo.toml")
  if filter then
    cmd = cmd .. " " .. vim.fn.shellescape(filter) .. " -- --nocapture"
  end
  exec_in_terminal(cmd)
end

keymap("n", "<leader>t", function() cargo_test() end, { desc = "Cargo test (all)" })
keymap("n", "<leader>T", function() cargo_test(vim.fn.expand("<cword>")) end,
  { desc = "Cargo test matching word under cursor" })

-- cargo test for the current file only: src/ files filter by module path, tests/ files by target
keymap("n", "<leader>tf", function()
  local root = vim.fs.root(0, "Cargo.toml")
  if not root then
    return vim.notify("Not in a cargo project", vim.log.levels.WARN)
  end
  local manifest = vim.fn.shellescape(root .. "/Cargo.toml")
  local rel = vim.fn.expand("%:p"):sub(#root + 2)
  local integration = rel:match("^tests/([^/]+)%.rs$")
  if integration then
    return exec_in_terminal("cargo test --manifest-path " .. manifest .. " --test " .. vim.fn.shellescape(integration))
  end
  local mod = rel:match("^src/(.+)%.rs$")
  if not mod then
    return vim.notify("Not a src/ or tests/ file", vim.log.levels.WARN)
  end
  mod = mod:gsub("/mod$", ""):gsub("/", "::")
  if mod == "lib" or mod == "main" then
    return vim.notify("Crate root: use <leader>t", vim.log.levels.WARN)
  end
  exec_in_terminal("cargo test --manifest-path " .. manifest .. " " .. vim.fn.shellescape(mod .. "::"))
end, { desc = "Cargo test current file" })

-- Compile only
keymap("n", "<leader>cb", function()
  local compile = build_cmds()
  if not compile then
    return vim.notify("Nothing to compile for this filetype", vim.log.levels.WARN)
  end
  exec_in_terminal(compile)
end, { desc = "Compile only" })

-- Terminal helpers
keymap("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Leave terminal mode" })
keymap("n", "<leader>x", "<cmd>bd!<CR>", { desc = "Close terminal/buffer" })