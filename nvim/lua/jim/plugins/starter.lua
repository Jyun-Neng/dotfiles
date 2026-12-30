-- Start screen, styled like LazyVim's dashboard
local starter = require("mini.starter")

-- Key, icon, label, action
local entries = {
  { "f", "", "Find File", "FzfLua files" },
  { "n", "", "New File", "ene | startinsert" },
  { "g", "", "Find Text", "FzfLua live_grep" },
  { "r", "", "Recent Files", "FzfLua oldfiles" },
  {
    "c",
    "",
    "Config",
    function()
      require("fzf-lua").files({ cwd = vim.fn.stdpath("config") })
    end,
  },
  { "m", "", "Mason", "Mason" },
  {
    "u",
    "",
    "Update Plugins",
    function()
      vim.pack.update()
    end,
  },
  { "q", "", "Quit", "qa" },
}

local width = 50 -- distance from the icon to the shortcut key

local items, by_name = {}, {}
for _, entry in ipairs(entries) do
  local key, icon, label, action = unpack(entry)
  items[#items + 1] = { name = label, action = action, section = "" }
  by_name[label] = { key = key, icon = icon }
end

-- Draw each item as "icon  label ........ key", with a blank line between items
local function style_items(content)
  local result = {}
  for _, line in ipairs(content) do
    local unit = line[1]
    if unit and unit.type == "item" then
      local info = by_name[unit.item.name]
      local padding = width - vim.fn.strdisplaywidth(unit.string) - 4
      result[#result + 1] = {
        { string = info.icon .. "  ", type = "icon", hl = "Function" },
        unit,
        { string = (" "):rep(padding) .. info.key, type = "key", hl = "Constant" },
      }
      result[#result + 1] = { { string = "", type = "empty" } }
    elseif not (unit and unit.type == "section") then
      result[#result + 1] = line
    end
  end
  return result
end

-- Swap the placeholder header for the greeting, then center every line in the window
local function center_lines(content, buf)
  local win = vim.fn.bufwinid(buf)
  if win < 0 then
    return content
  end
  local win_width = vim.api.nvim_win_get_width(win)
  local others = #content - 1
  local room = vim.api.nvim_win_get_height(win) - others

  local result = {}
  local function add(line, line_width)
    local pad = math.max(math.floor((win_width - line_width) / 2), 0)
    result[#result + 1] = vim.list_extend({ { string = (" "):rep(pad), type = "empty" } }, line)
  end

  for _, line in ipairs(content) do
    local kind = line[1] and line[1].type
    if kind == "header" then
      local greeting = require("jim.utils.greeting").lines(win_width - 4, room)
      local greeting_width = vim.fn.strdisplaywidth(greeting[1]) -- center it as one block
      for _, text in ipairs(greeting) do
        add({ { string = text, type = "header", hl = "MiniStarterHeader" } }, greeting_width)
      end
    elseif kind == "footer" then
      add(line, vim.fn.strdisplaywidth(line[1].string))
    else
      add(line, width)
    end
  end
  return result
end

local function footer()
  local plugins = #vim.pack.get(nil, { info = false })
  local ms = (vim.uv.hrtime() - vim.g.start_time) / 1e6
  return ("⚡ Neovim loaded %d plugins in %.0f ms"):format(plugins, ms)
end

local startup_text
starter.setup({
  header = "greeting", -- replaced in center_lines
  items = items,
  footer = function()
    startup_text = startup_text or footer() -- measure once, not on every redraw
    return startup_text
  end,
  content_hooks = { style_items, center_lines, starter.gen_hook.aligning("left", "center") },
  query_updaters = "", -- single keys run actions instead of filtering
})

vim.api.nvim_create_autocmd("User", {
  pattern = "MiniStarterOpened",
  callback = function(ev)
    vim.b[ev.buf].miniindentscope_disable = true -- no indent line through the greeting
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buf = ev.buf, nowait = true, desc = desc })
    end
    for _, entry in ipairs(entries) do
      local key, _, label, action = unpack(entry)
      map(key, type(action) == "string" and "<cmd>" .. action .. "<CR>" or action, label)
    end
    map("j", function()
      starter.update_current_item("next")
    end, "Next item")
    map("k", function()
      starter.update_current_item("prev")
    end, "Previous item")
  end,
})

-- Center it again when the sidebar opens or closes
vim.api.nvim_create_autocmd("WinResized", {
  callback = function()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      local buf = vim.api.nvim_win_get_buf(win)
      if vim.bo[buf].filetype == "ministarter" then
        starter.refresh(buf)
      end
    end
  end,
})
