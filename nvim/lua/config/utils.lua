-- Some utility functions like detecting the OS
-- getOS snippet based on: https://gist.github.com/Zbizu/43df621b3cd0dc460a76f7fe5aa87f30?permalink_comment_id=4814941#gistcomment-4814941
local getOS = {}

function getOS.getName()
  -- ask LuaJIT first (Neovim always runs LuaJIT)
  if jit then
    return jit.os
  end

  -- Unix, Linux variants fallback
  local fh = io.popen("uname -o 2>/dev/null", "r")
  if fh then
    local osname = fh:read("*l")
    fh:close()
    -- Normalize with what LuaJIT outputs on jit.os for Linux
    if osname == "GNU/Linux" then
      osname = "Linux"
    end
    return osname
  end

  return "Windows"
end

local utils = {
  getOS = getOS,
}

return utils
