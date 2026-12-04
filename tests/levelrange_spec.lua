-- Run from the addon directory with Lua 5.1 or later:
-- lua tests/levelrange_spec.lua
-- The game-facing functions below model the small 1.12 API surface used here.
local locale = "enUS"
function GetLocale() return locale end
function UnitName() return "Tester" end
function GetRealmName() return "Realm" end
function UnitFactionGroup() return "Horde", LEVELRANGE_HORDE end
local mapZone = 0
function GetCurrentMapZone() return mapZone end
strfind, strsub = string.find, string.sub
WorldMapFrame = { areaName = "" }
WorldMapDetailFrame = {}
DEFAULT_CHAT_FRAME = { AddMessage = function() end }
this = {}

LevelRangeTooltip = { lines = {}, visible = false }
function LevelRangeTooltip:SetOwner() end
function LevelRangeTooltip:SetBackdropBorderColor() end
function LevelRangeTooltip:ClearAllPoints() end
function LevelRangeTooltip:SetPoint() end
function LevelRangeTooltip:SetText(text) self.lines = {text} end
function LevelRangeTooltip:AddLine(text) self.lines[#self.lines + 1] = text end
function LevelRangeTooltip:AddDoubleLine(left, right)
    self.lines[#self.lines + 1] = left .. right
end
function LevelRangeTooltip:Show() self.visible = true end
function LevelRangeTooltip:Hide() self.visible = false end

local buttons = {}
for i = 1, 5 do
    buttons["LevelRangeOptionsFrameOpt" .. i] = {
        SetChecked = function(self, checked) self.checked = checked end
    }
end
function getglobal(name) return buttons[name] end

local function hasLine(expected)
    for _, line in ipairs(LevelRangeTooltip.lines) do
        if line == expected then return true end
    end
    return false
end

local function hover(name, selectedZone)
    WorldMapFrame.areaName = name
    mapZone = selectedZone or 0
    LevelRange_WorldMapButton_OnUpdate(0)
end

local locales = {
    {"enUS"}, {"esES", "esES"}, {"ptBR", "ptBR"},
    {"deDE", "deDE"}, {"frFR", "frFR"}, {"zhCN", "chZN"},
}
for _, entry in ipairs(locales) do
    locale = entry[1]
    dofile("Locale/LevelRange-enUS.lua")
    if entry[2] then dofile("Locale/LevelRange-" .. entry[2] .. ".lua") end
    dofile("LevelRange.lua")
    LevelRange_Initialize()
    assert(LevelRangeSettings[LEVELRANGE_REALMPLAYERNAME].showFishing == true, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_WINTERSPRING][1] == 330, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_DUROTAR][1] == 1, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_BARRENS][1] == 1, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_GILLIJIM][1] == 205, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_LAPIDIS][1] == 205, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_TELABIM][1] == 330, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_GRIMREACHES][1] == 130, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_NORTHWIND][1] == 130, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_BALOR][1] == 130, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_MOONWHISPERCOAST][1] == 330, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_BADLANDS] == nil, locale)
    assert(LEVELRANGE_FISHING[LEVELRANGE_HYJAL] == nil, locale)

    hover(LEVELRANGE_WINTERSPRING)
    assert(LevelRangeTooltip.visible and hasLine(string.format(LEVELRANGE_FLEVEL, 330)), locale)
    hover(LEVELRANGE_DUROTAR)
    assert(LevelRangeTooltip.visible and hasLine(string.format(LEVELRANGE_FLEVEL, 1)), locale)
    hover(LEVELRANGE_BARRENS)
    assert(LevelRangeTooltip.visible and hasLine(string.format(LEVELRANGE_FLEVEL, 1)), locale)
    hover(LEVELRANGE_HYJAL)
    for _, line in ipairs(LevelRangeTooltip.lines) do
        assert(not string.find(line, string.format(LEVELRANGE_FLEVEL, 330), 1, true), locale)
    end
    hover("Unknown zone")
    assert(not LevelRangeTooltip.visible, locale)
    hover(LEVELRANGE_BARRENS, 1)
    assert(not LevelRangeTooltip.visible, locale)

    LevelRangeSettings[LEVELRANGE_REALMPLAYERNAME].showFishing = false
    LevelRange_Initialize()
    assert(LevelRangeSettings[LEVELRANGE_REALMPLAYERNAME].showFishing == false, locale)
    loadSettings()
    assert(buttons.LevelRangeOptionsFrameOpt5.checked == false, locale)
    hover(LEVELRANGE_WINTERSPRING)
    assert(LevelRangeTooltip.visible and not hasLine(string.format(LEVELRANGE_FLEVEL, 330)), locale)
    LevelRange_SlashHandler("fishing")
    assert(LevelRangeSettings[LEVELRANGE_REALMPLAYERNAME].showFishing == true, locale)
    loadSettings()
    assert(buttons.LevelRangeOptionsFrameOpt5.checked == true, locale)
    hover(LEVELRANGE_DUROTAR)
    assert(hasLine(string.format(LEVELRANGE_FLEVEL, 1)), locale)

    -- The game accepts direct table iteration; an empty callable table models
    -- the childless fishing checkbox for standalone Lua 5.1+.
    this = {
        option = "showFishing",
        children = setmetatable({}, {__call = function() return nil end}),
        GetChecked = function() return false end,
    }
    LevelRangeOptionsCheckButton_OnClick()
    assert(LevelRangeSettings[LEVELRANGE_REALMPLAYERNAME].showFishing == false, locale)
    assert(LevelRange.Opts.showFishing == false, locale)
    this = {}
    toggleFishing()

    if locale == "esES" then
        assert(LEVELRANGE_MOONWHISPERCOAST == "Costa Susurrolunar")
        hover(" Costa Susurrolunar ")
        assert(LevelRangeTooltip.visible)
        assert(hasLine("Niveles 50 - 56"))
        assert(hasLine("Pesca mínima: 330"))
        assert(hasLine("|CFFcFcFcFBastión Fauces de Madera|r|CFFcFcFcF (60+)|r"))
        hover("Cuna del Invierno")
        assert(hasLine("Pesca mínima: 330"))
    end
end
print("LevelRange map, fishing settings and locales: OK")
