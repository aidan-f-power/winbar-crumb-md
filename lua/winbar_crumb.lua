local M = {}
function M.export()
  local cap = tonumber(os.getenv("MAX_LINES")) or 20
  local out, n = { "| Slot | Path |", "| --- | --- |" }, 0
  for item in (os.getenv("NVIM_BOOKMARKS") or ""):gmatch("[^:]+") do
    n = n + 1
    if n > cap then break end
    out[#out + 1] = string.format("| %d | %s |", n, item)
  end
  return table.concat(out, "\n")
end
return M