-- A switch with nothing behind it.
--
-- A feature that stands down on this game never registers its setting, and a
-- menu can still be drawing its row -- the other half's, or one of its own.
-- LEFT or RIGHT on one indexed nil and stopped the game (REUSABLE TMS and
-- FORGET HM MOVES on Crystal).
--
-- Run:  luajit tests/deadswitch_test.lua

local handle = assert(io.open("runtime/menu.lua"))
local source = handle:read("*a")
handle:close()
local body = assert(source:match("\n(local function stepValue%(.-\nend)\n"),
                    "could not find stepValue in runtime/menu.lua")
local stepValue = assert((loadstring or load)(body .. "\nreturn stepValue"))()

local failed = 0
local function ok(condition, description)
  if not condition then
    failed = failed + 1
    io.write("  FAIL  ", description, "\n")
  end
end

local fine, value = pcall(stepValue, nil, true, 1)
ok(fine and value == true, "a switch with no setting stays where it is: "
  .. tostring(value))
ok(stepValue({ type = "toggle" }, true, 1) == false, "a real one still turns")

-- ---- and neither is offered on Gold at all

local features = assert(loadfile("features.lua"))()
features = features.features or features
local seen = 0
for _, feature in ipairs(features) do
  if feature.id == "forgethm" or feature.id == "reusabletms" then
    seen = seen + 1
    ok(feature.gen1_only == true, feature.id .. " is not offered on Gold")
  end
end
ok(seen == 2, "both of them were looked at")

-- ALL 251 and GS BALL define no options, so they have no row to donate and
-- must leave the bundle to make the switch.
for _, feature in ipairs(features) do
  if feature.id == "gen251" or feature.id == "celebi" then
    seen = seen + 1
    ok(feature.enabledKey == nil, feature.id .. " gets a switch of the bundle's")
  end
end
ok(seen == 4, "and both of those")

io.write(("deadswitch: %s\n"):format(failed == 0 and "ok" or "failed"))
os.exit(failed == 0 and 0 or 1)
