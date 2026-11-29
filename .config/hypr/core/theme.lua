-- ══════════════════════════════════════════════════════════════
--                          THEME TOKENS
--                  github.com/pahasara/HyprDots
-- ══════════════════════════════════════════════════════════════

-- Change the whole look from this one file.
-- The active palette follows ~/.cache/waybar/current_theme, which waymod writes,
-- so Hyprland, waybar and rofi always use the same theme name.

local T = {}

function T.rgba(hex, alpha)
  return string.format("rgba(%s%s)", hex, alpha)
end
-- stylua: ignore start

-- ──────────────────────────────────────────────────────────────
-- PALETTES
-- ──────────────────────────────────────────────────────────────
-- accent -> accent2 on active borders, steel on inactive ones, ink for shadows.
-- Same names and colours as waybar/themes and rofi/themes (azure is the original look).
local PALETTES = {
  azure =   { accent = "33C7FF", accent2 = "3D7BFF", steel = "6E8CB8", ink = "030A18" },
  fluent =  { accent = "4CC2FF", accent2 = "0078D4", steel = "8E8E93", ink = "0C0C0D" },
  breeze =  { accent = "3DAEE9", accent2 = "1D99F3", steel = "7F8C8D", ink = "0F1112" },
  hacker =  { accent = "00FF55", accent2 = "00B83A", steel = "2F7A48", ink = "000401" },
  blood =   { accent = "FF5A47", accent2 = "C4122F", steel = "8F5A58", ink = "050001" },
  autumn =  { accent = "FF8A1F", accent2 = "E2542B", steel = "94785A", ink = "080402" },
  sakura =  { accent = "FF8FC7", accent2 = "B58CFF", steel = "9A7390", ink = "0A040C" },
  aurora =  { accent = "3DF2C0", accent2 = "8B7BFF", steel = "5F8E86", ink = "010809" },
  mono =    { accent = "F2F2F2", accent2 = "8F8F8F", steel = "707070", ink = "040404" },
}

-- Order used when picking a theme at random (look/modes.lua)
T.names = { "azure", "fluent", "breeze", "hacker", "blood", "autumn", "sakura", "aurora", "mono" }

local DEFAULT = "azure"
local STATE = (os.getenv("XDG_CACHE_HOME") or (os.getenv("HOME") .. "/.cache")) .. "/waybar/current_theme"

local function read_theme()
  local f = io.open(STATE, "r")
  if not f then
    return DEFAULT
  end
  local name = f:read("*l")
  f:close()
  name = name and name:match("^%s*(.-)%s*$")
  return PALETTES[name] and name or DEFAULT
end

T.name = read_theme()
local P = PALETTES[T.name]

T.accent  = P.accent
T.accent2 = P.accent2
T.steel   = P.steel
T.ink     = P.ink
T.cyan    = T.accent   -- old names, still used in commented-out snippets
T.azure   = T.accent2

-- ──────────────────────────────────────────────────────────────
-- GEOMETRY
-- ──────────────────────────────────────────────────────────────
T.gaps_in  = 5
T.gaps_out = 25
T.border   = 2
T.rounding = 16

-- ──────────────────────────────────────────────────────────────
-- BORDERS
-- ──────────────────────────────────────────────────────────────
T.border_active   = { colors = { T.rgba(T.accent, "EE"), T.rgba(T.accent2, "EE") }, angle = 45 }
T.border_inactive = T.rgba(T.steel, "55")

-- ──────────────────────────────────────────────────────────────
-- SHADOWS
-- ──────────────────────────────────────────────────────────────
T.shadow_active   = T.rgba(T.ink, "BB")
T.shadow_inactive = T.rgba(T.ink, "66")

-- ──────────────────────────────────────────────────────────────
-- EFFECTS
-- ──────────────────────────────────────────────────────────────
T.shader       = "vibrance.frag"  -- screen shader (toggle: SUPER+SHIFT+V)
T.blur_variant = "kawase"
-- stylua: ignore end

return T
