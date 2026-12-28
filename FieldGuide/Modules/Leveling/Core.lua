-- Levelling guide of the character: base shared by its files.
-- The route is not written in advance: it is computed again from the player's level, XP, position, quests and pace.
-- The guide has a table of its own (core.Leveling.module), apart from the rest of FieldGuide: "ns" in the files of this folder.
local _, core = ...
local ns = { core = core, FG = core.FG, L = core.L }
core.Leveling.module = ns

ns.CELL = 50 / 3

-- Packed text of the data files: base64 of a zlib stream
function ns.Unpack(text)
    local enc = C_EncodingUtil
    if not (enc and enc.DecodeBase64 and enc.DecompressString) then return nil end
    local raw = enc.DecodeBase64(text)
    if not raw then return nil end
    return enc.DecompressString(raw, Enum and Enum.CompressionMethod and Enum.CompressionMethod.Zlib or 0)
end

-- Settings and per-character data live in FieldGuide's own saved variables
function ns.Opt() return core.db.profile.leveling end
function ns.Char()
    local c = core.db.char.leveling
    if type(c) ~= "table" then
        c = { skipped = {}, pace = 1 }
        core.db.char.leveling = c
    end
    c.skipped = c.skipped or {}
    return c
end

-- Simple internal events: ns.On("name", fn), ns.Fire("name", ...)
local handlers = {}
function ns.On(name, fn)
    handlers[name] = handlers[name] or {}
    table.insert(handlers[name], fn)
end
function ns.Fire(name, ...)
    for _, fn in ipairs(handlers[name] or {}) do fn(...) end
end
