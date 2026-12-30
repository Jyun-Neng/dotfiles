-- Time-of-day greeting for the start screen, drawn as large as the window allows
local M = {}

local big = {
  GOOD = {
    " ██████╗  ██████╗  ██████╗ ██████╗ ",
    "██╔════╝ ██╔═══██╗██╔═══██╗██╔══██╗",
    "██║  ███╗██║   ██║██║   ██║██║  ██║",
    "██║   ██║██║   ██║██║   ██║██║  ██║",
    "╚██████╔╝╚██████╔╝╚██████╔╝██████╔╝",
    " ╚═════╝  ╚═════╝  ╚═════╝ ╚═════╝ ",
  },
  MORNING = {
    "███╗   ███╗ ██████╗ ██████╗ ███╗   ██╗██╗███╗   ██╗ ██████╗ ",
    "████╗ ████║██╔═══██╗██╔══██╗████╗  ██║██║████╗  ██║██╔════╝ ",
    "██╔████╔██║██║   ██║██████╔╝██╔██╗ ██║██║██╔██╗ ██║██║  ███╗",
    "██║╚██╔╝██║██║   ██║██╔══██╗██║╚██╗██║██║██║╚██╗██║██║   ██║",
    "██║ ╚═╝ ██║╚██████╔╝██║  ██║██║ ╚████║██║██║ ╚████║╚██████╔╝",
    "╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝╚═╝  ╚═══╝ ╚═════╝ ",
  },
  AFTERNOON = {
    " █████╗ ███████╗████████╗███████╗██████╗ ███╗   ██╗ ██████╗  ██████╗ ███╗   ██╗",
    "██╔══██╗██╔════╝╚══██╔══╝██╔════╝██╔══██╗████╗  ██║██╔═══██╗██╔═══██╗████╗  ██║",
    "███████║█████╗     ██║   █████╗  ██████╔╝██╔██╗ ██║██║   ██║██║   ██║██╔██╗ ██║",
    "██╔══██║██╔══╝     ██║   ██╔══╝  ██╔══██╗██║╚██╗██║██║   ██║██║   ██║██║╚██╗██║",
    "██║  ██║██║        ██║   ███████╗██║  ██║██║ ╚████║╚██████╔╝╚██████╔╝██║ ╚████║",
    "╚═╝  ╚═╝╚═╝        ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝  ╚═════╝ ╚═╝  ╚═══╝",
  },
  EVENING = {
    "███████╗██╗   ██╗███████╗███╗   ██╗██╗███╗   ██╗ ██████╗ ",
    "██╔════╝██║   ██║██╔════╝████╗  ██║██║████╗  ██║██╔════╝ ",
    "█████╗  ██║   ██║█████╗  ██╔██╗ ██║██║██╔██╗ ██║██║  ███╗",
    "██╔══╝  ╚██╗ ██╔╝██╔══╝  ██║╚██╗██║██║██║╚██╗██║██║   ██║",
    "███████╗ ╚████╔╝ ███████╗██║ ╚████║██║██║ ╚████║╚██████╔╝",
    "╚══════╝  ╚═══╝  ╚══════╝╚═╝  ╚═══╝╚═╝╚═╝  ╚═══╝ ╚═════╝ ",
  },
  JIM = {
    "     ██╗██╗███╗   ███╗",
    "     ██║██║████╗ ████║",
    "     ██║██║██╔████╔██║",
    "██   ██║██║██║╚██╔╝██║",
    "╚█████╔╝██║██║ ╚═╝ ██║",
    " ╚════╝ ╚═╝╚═╝     ╚═╝",
  },
}

local medium = {
  GOOD = {
    "╔═╗┌─┐┌─┐┌┬┐",
    "║ ╦│ ││ │ ││",
    "╚═╝└─┘└─┘─┴┘",
  },
  MORNING = {
    "╔╦╗┌─┐┬─┐┌┐┌┬┌┐┌┌─┐",
    "║║║│ │├┬┘││││││││ ┬",
    "╩ ╩└─┘┴└─┘└┘┴┘└┘└─┘",
  },
  AFTERNOON = {
    "╔═╗┌─┐┌┬┐┌─┐┬─┐┌┐┌┌─┐┌─┐┌┐┌",
    "╠═╣├┤  │ ├┤ ├┬┘││││ ││ ││││",
    "╩ ╩└   ┴ └─┘┴└─┘└┘└─┘└─┘┘└┘",
  },
  EVENING = {
    "╔═╗┬  ┬┌─┐┌┐┌┬┌┐┌┌─┐",
    "║╣ └┐┌┘├┤ ││││││││ ┬",
    "╚═╝ └┘ └─┘┘└┘┴┘└┘└─┘",
  },
  JIM = {
    " ╦┬┌┬┐",
    " ║││││",
    "╚╝┴┴ ┴",
  },
}

-- Put words side by side
local function row(font, words)
  local lines = {}
  for i = 1, #font.JIM do
    local parts = {}
    for _, word in ipairs(words) do
      parts[#parts + 1] = font[word][i]
    end
    lines[i] = table.concat(parts, "   ")
  end
  return lines
end

-- Put one row under another, each centered
local function stack(top, bottom)
  local gap = vim.fn.strdisplaywidth(top[1]) - vim.fn.strdisplaywidth(bottom[1])
  local lines = vim.list_extend({}, top)
  for _, line in ipairs(bottom) do
    lines[#lines + 1] = (" "):rep(math.floor(gap / 2)) .. line
  end
  return lines
end

local function part_of_day()
  local hour = tonumber(os.date("%H"))
  if hour >= 5 and hour < 12 then
    return "MORNING"
  elseif hour >= 12 and hour < 18 then
    return "AFTERNOON"
  end
  return "EVENING"
end

-- Return the largest greeting that fits, as a list of lines
function M.lines(max_width, max_height)
  local part = part_of_day()
  local choices = {
    row(big, { "GOOD", part, "JIM" }),
    stack(row(big, { "GOOD", part }), big.JIM),
    row(medium, { "GOOD", part, "JIM" }),
  }
  for _, lines in ipairs(choices) do
    if vim.fn.strdisplaywidth(lines[1]) <= max_width and #lines <= max_height then
      return lines
    end
  end
  return { "Good " .. part:lower() .. ", Jim" }
end

return M
