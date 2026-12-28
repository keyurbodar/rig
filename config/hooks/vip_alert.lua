-- Sandboxed Lua 5.1 on_ingest hook for high-signal VIP / breaking alerts.
-- Return a list of { topic = "...", message = "...", item_ids = { ... } } tables.
-- Alerts are logged and forwarded to any configured [[webhooks]] subscribed to "alert".
local alerts = {}
for _, item in ipairs(items) do
  local text = string.lower(item.text or "")
  local views = item.views or 0
  local quotes = item.quotes or 0
  if views >= 50000 or quotes >= 25 then
    alerts[#alerts + 1] = {
      topic = "breakout",
      message = "@" .. (item.author_handle or "unknown") .. " (" .. views .. " views, " .. quotes .. " quotes): " .. string.sub(item.text or "", 1, 120),
      item_ids = { item.id },
    }
  elseif string.find(text, "mainnet") or string.find(text, "launches") or string.find(text, "sec ") or string.find(text, "acquisition") then
    alerts[#alerts + 1] = {
      topic = "breaking",
      message = "@" .. (item.author_handle or "unknown") .. ": " .. string.sub(item.text or "", 1, 120),
      item_ids = { item.id },
    }
  end
end
return alerts
