-- =========================================================
-- ForeverPrestige Data Tracking Layer
-- Versioned, extensible ID registry for future achievement systems.
-- This module deliberately stores only IDs observed from the live client.
-- It does not invent IDs or infer completion from display names.
-- =========================================================

local ADDON_NAME = "ForeverPrestige"
local DATA_VERSION = 1

ForeverPrestigeData = ForeverPrestigeData or {}
local API = ForeverPrestigeData

-- NorgannonDB is an optional, community-maintained WoW Forever database.
-- The addon remains fully functional when it is not installed.
local DATABASE_KIND = {
    quests = "quests",
    creatures = "npcs",
    items = "items",
    zones = "zones",
    instances = "instances",
    objects = "objects",
    factions = "factions",
    professions = "recipes",
}

local function GetDatabaseRecord(domain, id)
    local kind = DATABASE_KIND[domain]
    if not kind or type(NorgannonDB) ~= "table" then return nil end

    if type(NorgannonDB.RequireSchema) == "function" then
        local ok, supported = pcall(NorgannonDB.RequireSchema, NorgannonDB, 1, 3)
        if not ok or supported ~= true then return nil end
    end

    if type(NorgannonDB.Get) == "function" then
        local ok, record = pcall(NorgannonDB.Get, NorgannonDB, kind, id)
        if ok and type(record) == "table" then return record end
    end

    local collection = NorgannonDB[kind]
    if type(collection) == "table" then
        local record = collection[id] or collection[tostring(id)]
        if type(record) == "table" then return record end
    end
    return nil
end

local function DatabaseMetadata(domain, id)
    local record = GetDatabaseRecord(domain, id)
    if not record then return nil end

    local result = {}
    local fields = {
        quests = { "name", "level", "zoneOrSort", "minLevel", "maxLevel" },
        creatures = { "name", "subName", "rank", "zone", "minLevel", "maxLevel" },
        items = { "name", "level", "requiredLevel", "class", "subClass" },
        zones = { "name", "parent", "uiMapId" },
        instances = { "name", "type", "level", "maxPlayers" },
        objects = { "name", "zone" },
        factions = { "name" },
        professions = { "name" },
    }
    for _, field in ipairs(fields[domain] or {}) do
        local value = record[field]
        local kind = type(value)
        if kind == "string" or kind == "number" or kind == "boolean" then
            result[field] = value
        end
    end
    return next(result) and result or nil
end

function API.IsDatabaseAvailable()
    if type(NorgannonDB) ~= "table" then return false end
    if type(NorgannonDB.RequireSchema) ~= "function" then return false end
    local ok, supported = pcall(NorgannonDB.RequireSchema, NorgannonDB, 1, 3)
    return ok and supported == true
end

function API.GetDatabaseRecord(domain, id)
    local validID = tonumber(id)
    if not validID or validID <= 0 or validID ~= math.floor(validID) then return nil end
    return GetDatabaseRecord(domain, validID)
end

-- The registry is intentionally domain-neutral so future systems can add
-- achievements without changing the SavedVariables schema.
local DOMAINS = {
    quests = true,
    creatures = true,
    bosses = true,
    items = true,
    spells = true,
    zones = true,
    instances = true,
    factions = true,
    achievements = true,
    objects = true,
    professions = true,
    mounts = true,
    pets = true,
    skills = true,
}

local function ValidID(value)
    local id = tonumber(value)
    if not id or id <= 0 or id ~= math.floor(id) then return nil end
    return id
end

local STAT_BY_DOMAIN = {
    creatures = "dataUniqueCreatures",
    bosses = "dataUniqueBosses",
    items = "dataUniqueItems",
    spells = "dataUniqueSpells",
    zones = "dataUniqueZones",
    instances = "dataUniqueInstances",
}

local ACHIEVEMENT_MILESTONES = {
    { domain = "creatures", targets = { 25, 100, 250, 500, 1000 } },
    { domain = "bosses", targets = { 1, 5, 10, 25, 50 } },
    { domain = "items", targets = { 10, 50, 100, 250, 500 } },
    { domain = "spells", targets = { 10, 50, 100, 250 } },
    { domain = "zones", targets = { 5, 10, 25, 50 } },
    { domain = "instances", targets = { 1, 5, 10, 25 } },
}

local function SyncStats(store)
    if type(ForeverPrestigeDB) ~= "table" then return end
    ForeverPrestigeDB.stats = ForeverPrestigeDB.stats or {}
    for domain, stat in pairs(STAT_BY_DOMAIN) do
        ForeverPrestigeDB.stats[stat] = tonumber(store.counts[domain]) or 0
    end
end

function API.AttachAchievements(achievementList)
    if type(achievementList) ~= "table" then return 0 end
    local added = 0
    for _, group in ipairs(ACHIEVEMENT_MILESTONES) do
        local stat = STAT_BY_DOMAIN[group.domain]
        for _, target in ipairs(group.targets) do
            local id = "DATA_" .. string.upper(group.domain) .. "_" .. target
            local exists = false
            for _, current in ipairs(achievementList) do
                if current.id == id then exists = true break end
            end
            if not exists then
                achievementList[#achievementList + 1] = {
                    id = id,
                    icon = "Interface\\\\Icons\\\\Achievement_General",
                    category = "Collection",
                    name = "Cataloguer: " .. string.upper(group.domain) .. " " .. target,
                    description = "Discover " .. target .. " unique " .. group.domain .. " IDs.",
                    type = "stat",
                    stat = stat,
                    target = target,
                    reward = math.max(1000, target * 100),
                }
                added = added + 1
            end
        end
    end
    return added
end

local function GetStore()
    if type(ForeverPrestigeDB) ~= "table" then return nil end
    ForeverPrestigeDB.dataTracking = ForeverPrestigeDB.dataTracking or {}
    local store = ForeverPrestigeDB.dataTracking
    store.version = DATA_VERSION
    store.ids = store.ids or {}
    store.counts = store.counts or {}
    store.metadata = store.metadata or {}
    store.zoneNames = store.zoneNames or {}
    store.lastUpdated = store.lastUpdated or 0
    for domain in pairs(DOMAINS) do
        store.ids[domain] = store.ids[domain] or {}
        store.counts[domain] = tonumber(store.counts[domain]) or 0
    end
    SyncStats(store)
    return store
end

-- Public API: other addon modules can register any future ID-backed activity.
function API.RecordID(domain, value, metadata)
    if not DOMAINS[domain] then return false, "unknown domain" end
    local id = ValidID(value)
    if not id then return false, "invalid ID" end
    local store = GetStore()
    if not store then return false, "profile unavailable" end

    local key = tostring(id)
    if store.ids[domain][key] then return false, "already recorded" end

    store.ids[domain][key] = true
    store.counts[domain] = store.counts[domain] + 1
    metadata = type(metadata) == "table" and metadata or DatabaseMetadata(domain, id)
    if type(metadata) == "table" then
        -- Keep only primitive metadata; never persist client secret values.
        local safe = {}
        for k, v in pairs(metadata) do
            local kind = type(v)
            if type(k) == "string" and (kind == "string" or kind == "number" or kind == "boolean") then
                safe[k] = v
            end
        end
        if next(safe) then store.metadata[domain .. ":" .. key] = safe end
    end
    store.lastUpdated = time and time() or 0
    SyncStats(store)
    if type(CheckAchievements) == "function" and type(ForeverPrestigeDB) == "table" then
        pcall(CheckAchievements, ForeverPrestigeDB)
    end
    return true
end

function API.HasID(domain, value)
    if not DOMAINS[domain] then return false end
    local id = ValidID(value)
    local store = GetStore()
    return id ~= nil and store ~= nil and store.ids[domain][tostring(id)] == true
end

function API.GetCount(domain)
    if not DOMAINS[domain] then return 0 end
    local store = GetStore()
    return store and (tonumber(store.counts[domain]) or 0) or 0
end

function API.GetDomains()
    local result = {}
    for domain in pairs(DOMAINS) do result[#result + 1] = domain end
    table.sort(result)
    return result
end

local function CreatureIDFromGUID(guid)
    if type(guid) ~= "string" then return nil end
    -- Classic/Forever creature GUID: Creature-0-...-<NPC ID>-...
    local id = guid:match("^Creature%-.-%-(%d+)%-")
        or guid:match("^Vehicle%-.-%-(%d+)%-")
    return ValidID(id)
end

local function ItemIDFromLink(message)
    if type(message) ~= "string" then return nil end
    return ValidID(message:match("|Hitem:(%d+)"))
end

local function CurrentZoneID()
    if type(GetCurrentMapAreaID) == "function" then
        local ok, id = pcall(GetCurrentMapAreaID)
        if ok then return ValidID(id) end
    end
    if type(C_Map) == "table" and type(C_Map.GetBestMapForUnit) == "function" then
        local ok, id = pcall(C_Map.GetBestMapForUnit, "player")
        if ok then return ValidID(id) end
    end
    return nil
end

local function RecordInventory()
    if type(GetContainerNumSlots) == "function" and type(GetContainerItemID) == "function" then
        local bagCount = tonumber(NUM_BAG_SLOTS) or 4
        for bag = 0, bagCount do
            local ok, slots = pcall(GetContainerNumSlots, bag)
            if ok then
                for slot = 1, (tonumber(slots) or 0) do
                    local itemOK, itemID = pcall(GetContainerItemID, bag, slot)
                    if itemOK then API.RecordID("items", itemID) end
                end
            end
        end
    end
    if type(GetInventoryItemID) == "function" then
        for slot = 1, 19 do
            local ok, itemID = pcall(GetInventoryItemID, "player", slot)
            if ok then API.RecordID("items", itemID) end
        end
    end
end

-- The bank is only queried while it is open. Classic container IDs use -1
-- for the main bank and NUM_BAG_SLOTS+1 onward for purchased bank bags.
local bankOpen = false

local function RecordBankInventory()
    if not bankOpen or type(GetContainerNumSlots) ~= "function"
        or type(GetContainerItemID) ~= "function" then return end

    local function scanBankBag(bag)
        local ok, slots = pcall(GetContainerNumSlots, bag)
        if not ok then return end
        for slot = 1, (tonumber(slots) or 0) do
            local itemOK, itemID = pcall(GetContainerItemID, bag, slot)
            if itemOK and itemID then API.RecordID("items", itemID) end
        end
    end

    scanBankBag(-1)
    local firstBankBag = (tonumber(NUM_BAG_SLOTS) or 4) + 1
    local bankBagCount = tonumber(NUM_BANKBAGSLOTS) or 7
    for bag = firstBankBag, firstBankBag + bankBagCount - 1 do
        scanBankBag(bag)
    end
end

local function RecordCurrentZone()
    local id = CurrentZoneID()
    if id then API.RecordID("zones", id) end

    if type(GetInstanceInfo) == "function" then
        local ok, _, _, _, _, _, _, instanceID = pcall(GetInstanceInfo)
        if ok then API.RecordID("instances", instanceID) end
    end

    if type(GetRealZoneText) == "function" then
        local ok, name = pcall(GetRealZoneText)
        if ok and type(name) == "string" and name ~= "" then
            local store = GetStore()
            if store then store.zoneNames[string.lower(name)] = true end
        end
    end
end

-- Recover spell IDs already known by the character. Cast events alone cannot
-- reconstruct spells learned or used before this tracker was installed.
local function SpellIDFromBookSlot(slot)
    if type(GetSpellBookItemInfo) == "function" then
        local ok, _, spellID = pcall(GetSpellBookItemInfo, slot, BOOKTYPE_SPELL or "spell")
        if ok then
            spellID = ValidID(spellID)
            if spellID then return spellID end
        end
    end

    if type(GetSpellLink) == "function" then
        local ok, link = pcall(GetSpellLink, slot, BOOKTYPE_SPELL or "spell")
        if ok and type(link) == "string" then
            return ValidID(link:match("|Hspell:(%d+)"))
        end
    end
    return nil
end

local function RecordKnownSpells()
    local seen = {}
    local scanned = 0

    local function scanSlot(slot)
        slot = tonumber(slot)
        if not slot or slot < 1 or slot ~= math.floor(slot) or seen[slot] then return end
        seen[slot] = true
        local spellID = SpellIDFromBookSlot(slot)
        if spellID and API.RecordID("spells", spellID) then
            scanned = scanned + 1
        end
    end

    if type(GetNumSpellTabs) == "function" and type(GetSpellTabInfo) == "function" then
        local ok, tabCount = pcall(GetNumSpellTabs)
        if ok then
            for tab = 1, tonumber(tabCount) or 0 do
                local tabOK, _, _, offset, numSpells = pcall(GetSpellTabInfo, tab)
                if tabOK then
                    offset = tonumber(offset) or 0
                    numSpells = tonumber(numSpells) or 0
                    for slot = offset + 1, offset + numSpells do
                        scanSlot(slot)
                    end
                end
            end
        end
    end

    -- Some client builds expose the flat spellbook count even when tab
    -- metadata is incomplete; scanning it as a fallback also catches gaps.
    if type(GetNumSpellBookItems) == "function" then
        local ok, count = pcall(GetNumSpellBookItems)
        if ok then
            for slot = 1, tonumber(count) or 0 do scanSlot(slot) end
        end
    end

    return scanned
end

local frame = CreateFrame("Frame")
local registered = false

local function RegisterTrackingEvents()
    if registered then return end
    registered = true

    -- All events below are checked against the WoW Forever 1.60.1 API
    -- coverage manifest in CI. Keep event additions validated there.
    local events = {
        "QUEST_TURNED_IN",
        "PARTY_KILL",
        "UNIT_DIED",
        "ENCOUNTER_END",
        "ZONE_CHANGED",
        "ZONE_CHANGED_NEW_AREA",
        "CHAT_MSG_LOOT",
        "UNIT_SPELLCAST_SUCCEEDED",
        "SPELLS_CHANGED",
        "BAG_UPDATE",
        "BANKFRAME_OPENED",
        "BANKFRAME_CLOSED",
        "PLAYERBANKSLOTS_CHANGED",
        "PLAYER_EQUIPMENT_CHANGED",
        "PLAYER_ENTERING_WORLD",
    }
    for _, event in ipairs(events) do
        local ok = pcall(frame.RegisterEvent, frame, event)
        if not ok then
            registered = false
            if type(print) == "function" then
                print("|cffff5555ForeverPrestige: unable to register data event " .. event .. "|r")
            end
        end
    end
end

frame:SetScript("OnEvent", function(_, event, ...)
    if event == "ADDON_LOADED" then
        local loaded = ...
        if loaded == ADDON_NAME then
            RegisterTrackingEvents()
            if C_Timer and type(C_Timer.After) == "function" then
                C_Timer.After(1, function()
                    GetStore()
                    RecordKnownSpells()
                end)
            else
                GetStore()
                RecordKnownSpells()
            end
        end
        return
    end

    if not GetStore() then return end

    if event == "QUEST_TURNED_IN" then
        local questID = ...
        API.RecordID("quests", questID)

    elseif event == "PARTY_KILL" then
        local _, targetGUID = ...
        local id = CreatureIDFromGUID(targetGUID)
        if id then API.RecordID("creatures", id) end

    elseif event == "UNIT_DIED" then
        local guid = ...
        local id = CreatureIDFromGUID(guid)
        if id then API.RecordID("creatures", id) end

    elseif event == "ENCOUNTER_END" then
        local encounterID, encounterName, difficultyID, groupSize, success = ...
        if tonumber(success) == 1 then
            API.RecordID("bosses", encounterID, {
                name = type(encounterName) == "string" and encounterName or nil,
                difficulty = tonumber(difficultyID),
                groupSize = tonumber(groupSize),
            })
        end

    elseif event == "CHAT_MSG_LOOT" then
        local message = ...
        local itemID = ItemIDFromLink(message)
        if itemID then API.RecordID("items", itemID) end

    elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
        local unit, spell, rank, lineID, spellID = ...
        if unit == "player" then
            spellID = ValidID(spellID)
            if not spellID and type(GetSpellInfo) == "function" and spell then
                local ok, _, _, _, _, _, _, resolvedID = pcall(GetSpellInfo, spell)
                if ok then spellID = ValidID(resolvedID) end
            end
            if spellID then API.RecordID("spells", spellID) end
        end

    elseif event == "SPELLS_CHANGED" then
        RecordKnownSpells()

    elseif event == "BANKFRAME_OPENED" then
        bankOpen = true
        RecordBankInventory()

    elseif event == "BANKFRAME_CLOSED" then
        bankOpen = false

    elseif event == "PLAYERBANKSLOTS_CHANGED" then
        if bankOpen then RecordBankInventory() end

    elseif event == "BAG_UPDATE" or event == "PLAYER_EQUIPMENT_CHANGED"
        or event == "PLAYER_ENTERING_WORLD" then
        RecordInventory()
        if bankOpen then RecordBankInventory() end
        RecordCurrentZone()
        if event == "PLAYER_ENTERING_WORLD" then RecordKnownSpells() end

    elseif event == "ZONE_CHANGED" or event == "ZONE_CHANGED_NEW_AREA" then
        RecordCurrentZone()
    end
end)

frame:RegisterEvent("ADDON_LOADED")

-- Public schema metadata for diagnostics and future feature modules.
API.SchemaVersion = DATA_VERSION
API.Domains = DOMAINS
