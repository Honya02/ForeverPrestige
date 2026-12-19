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
    recipes = "recipes",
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
        factions = { "name", "reaction", "currentStanding", "currentReactionThreshold", "nextReactionThreshold" },
        professions = { "name", "skillLine" },
        recipes = { "name", "profession", "skillLine" },
        skills = { "name", "rank", "maxRank" },
        mounts = { "name", "spellID", "mountType" },
        pets = { "name", "speciesID", "source" },
        seenCreatures = { "name", "level", "classification" },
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
    recipes = true,
    seenCreatures = true,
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
    mounts = "dataUniqueMounts",
    pets = "dataUniquePets",
    factions = "dataUniqueFactions",
    professions = "dataUniqueProfessions",
    recipes = "dataUniqueRecipes",
    skills = "dataUniqueSkills",
    seenCreatures = "dataUniqueSeenCreatures",
}

-- Native appearance categories used by the WoW Forever Collections UI.
-- Values are Enum.TransmogCollectionType from the 1.60.1 client API.
local TRANSMOG_SLOT_ORDER = {
    { key = "HEAD", label = "Head", stat = "transmogHead", category = 1, icon = "Interface\\Icons\\INV_Helmet_03" },
    { key = "SHOULDERS", label = "Shoulders", stat = "transmogShoulders", category = 2, icon = "Interface\\Icons\\INV_Shoulder_05" },
    { key = "CHEST", label = "Chest", stat = "transmogChest", category = 4, icon = "Interface\\Icons\\INV_Chest_Chain_16" },
    { key = "WRISTS", label = "Wrists", stat = "transmogWrists", category = 7, icon = "Interface\\Icons\\INV_Bracer_14" },
    { key = "HANDS", label = "Hands", stat = "transmogHands", category = 8, icon = "Interface\\Icons\\INV_Gauntlets_25" },
    { key = "WAIST", label = "Waist", stat = "transmogWaist", category = 9, icon = "Interface\\Icons\\INV_Belt_26" },
    { key = "LEGS", label = "Legs", stat = "transmogLegs", category = 10, icon = "Interface\\Icons\\INV_Pants_06" },
    { key = "FEET", label = "Feet", stat = "transmogFeet", category = 11, icon = "Interface\\Icons\\INV_Boots_05" },
    { key = "BACK", label = "Back", stat = "transmogBack", category = 3, icon = "Interface\\Icons\\INV_Misc_Cape_02" },
    { key = "WAND", label = "Wands", stat = "transmogWand", category = 12, icon = "Interface\\Icons\\INV_Wand_01" },
    { key = "ONEH_AXE", label = "One-Handed Axes", stat = "transmogOneHAxe", category = 13, icon = "Interface\\Icons\\INV_Axe_01" },
    { key = "ONEH_SWORD", label = "One-Handed Swords", stat = "transmogOneHSword", category = 14, icon = "Interface\\Icons\\INV_Sword_01" },
    { key = "ONEH_MACE", label = "One-Handed Maces", stat = "transmogOneHMace", category = 15, icon = "Interface\\Icons\\INV_Mace_01" },
    { key = "DAGGER", label = "Daggers", stat = "transmogDagger", category = 16, icon = "Interface\\Icons\\INV_Weapon_ShortBlade_01" },
    { key = "FIST", label = "Fist Weapons", stat = "transmogFist", category = 17, icon = "Interface\\Icons\\INV_Weapon_ShortBlade_02" },
    { key = "SHIELD", label = "Shields", stat = "transmogShield", category = 18, icon = "Interface\\Icons\\INV_Shield_04" },
    { key = "HOLDABLE", label = "Off-hand Items", stat = "transmogHoldable", category = 19, icon = "Interface\\Icons\\INV_Offhand_DalaranOrb" },
    { key = "TWOH_AXE", label = "Two-Handed Axes", stat = "transmogTwoHAxe", category = 20, icon = "Interface\\Icons\\INV_Axe_02" },
    { key = "TWOH_SWORD", label = "Two-Handed Swords", stat = "transmogTwoHSword", category = 21, icon = "Interface\\Icons\\INV_Sword_05" },
    { key = "TWOH_MACE", label = "Two-Handed Maces", stat = "transmogTwoHMace", category = 22, icon = "Interface\\Icons\\INV_Hammer_01" },
    { key = "STAFF", label = "Staves", stat = "transmogStaff", category = 23, icon = "Interface\\Icons\\INV_Staff_13" },
    { key = "POLEARM", label = "Polearms", stat = "transmogPolearm", category = 24, icon = "Interface\\Icons\\INV_Weapon_Halberd_01" },
    { key = "BOW", label = "Bows", stat = "transmogBow", category = 25, icon = "Interface\\Icons\\INV_Weapon_Bow_07" },
    { key = "GUN", label = "Guns", stat = "transmogGun", category = 26, icon = "Interface\\Icons\\INV_Weapon_Rifle_01" },
    { key = "CROSSBOW", label = "Crossbows", stat = "transmogCrossbow", category = 27, icon = "Interface\\Icons\\INV_Weapon_Crossbow_01" },
    { key = "WARGLAIVES", label = "Warglaives", stat = "transmogWarglaives", category = 28, icon = "Interface\\Icons\\INV_Weapon_Glaive_01" },
    { key = "PAIRED", label = "Paired Weapons", stat = "transmogPaired", category = 29, icon = "Interface\\Icons\\INV_Weapon_ShortBlade_01" },
}

-- Milestones scale with the real appearance count in each native category.
-- A maximum of 131 produces 10, 20, 35, 60, 80, 100, 131.
local TRANSMOG_MILESTONE_PERCENTAGES = { 0.08, 0.15, 0.27, 0.46, 0.61, 0.76, 1 }
local TRANSMOG_MAX_COUNTS = {}
local TRANSMOG_TOTAL_MAX = 0

local function SyncStats(store)
    if type(ForeverPrestigeDB) ~= "table" then return end
    ForeverPrestigeDB.stats = ForeverPrestigeDB.stats or {}
    for domain, stat in pairs(STAT_BY_DOMAIN) do
        ForeverPrestigeDB.stats[stat] = tonumber(store.counts[domain]) or 0
    end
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

local function ReadNativeTransmogCollection()
    local collection = C_TransmogCollection
    if type(collection) ~= "table"
        or type(collection.GetCategoryTotal) ~= "function"
        or type(collection.GetCategoryCollectedCount) ~= "function" then
        return nil
    end

    local counts, maximums = {}, {}
    local totalCollected, totalMaximum = 0, 0

    for _, slot in ipairs(TRANSMOG_SLOT_ORDER) do
        local totalOK, maximum = pcall(collection.GetCategoryTotal, slot.category)
        local countOK, collected = pcall(collection.GetCategoryCollectedCount, slot.category)
        if not totalOK or not countOK
            or type(maximum) ~= "number" or type(collected) ~= "number" then
            return nil
        end

        maximum = math.max(0, math.floor(maximum))
        collected = math.max(0, math.floor(collected))
        if collected > maximum then collected = maximum end

        counts[slot.key] = collected
        maximums[slot.key] = maximum
        totalCollected = totalCollected + collected
        totalMaximum = totalMaximum + maximum
    end

    -- Do not overwrite valid stats with zero while the client collection is loading.
    if totalMaximum <= 0 then return nil end

    return {
        counts = counts,
        maximums = maximums,
        totalCollected = totalCollected,
        totalMaximum = totalMaximum,
    }
end

local function ApplyNativeTransmogStats(snapshot)
    if type(ForeverPrestigeDB) ~= "table" or type(snapshot) ~= "table" then return end
    ForeverPrestigeDB.stats = ForeverPrestigeDB.stats or {}

    for _, slot in ipairs(TRANSMOG_SLOT_ORDER) do
        ForeverPrestigeDB.stats[slot.stat] = snapshot.counts[slot.key] or 0
        TRANSMOG_MAX_COUNTS[slot.key] = snapshot.maximums[slot.key] or 0
    end

    ForeverPrestigeDB.stats.transmogTotal = snapshot.totalCollected or 0
    TRANSMOG_TOTAL_MAX = snapshot.totalMaximum or 0
end

local function BuildTransmogMilestones(maximum)
    local targets = {}
    local previous = 0
    maximum = math.max(0, math.floor(tonumber(maximum) or 0))
    if maximum == 0 then return targets end

    for _, percentage in ipairs(TRANSMOG_MILESTONE_PERCENTAGES) do
        local target = math.floor(maximum * percentage + 0.5)
        target = math.max(1, math.min(maximum, target))
        if target > previous then
            targets[#targets + 1] = target
            previous = target
        end
    end

    if previous < maximum then targets[#targets + 1] = maximum end
    return targets
end

local function AddTransmogAchievements(achievementList)
    local added = 0
    local function Add(id, icon, name, description, stat, target, slotKey, overall)
        for _, current in ipairs(achievementList) do
            if current.id == id then return end
        end
        achievementList[#achievementList + 1] = {
            id = id,
            icon = icon,
            category = "Collection",
            name = name,
            description = description,
            type = "stat",
            stat = stat,
            target = target,
            transmogSlot = slotKey,
            transmogOverall = overall and true or nil,
            reward = math.max(1000, target * 100),
        }
        added = added + 1
    end

    for _, slot in ipairs(TRANSMOG_SLOT_ORDER) do
        local maximum = TRANSMOG_MAX_COUNTS[slot.key] or 0
        for _, target in ipairs(BuildTransmogMilestones(maximum)) do
            Add(
                "TRANSMOG_APPEARANCE_" .. slot.key .. "_" .. target,
                slot.icon,
                slot.label .. " Collection: " .. target .. " Collected",
                "Collect " .. target .. " unique appearances in the WoW Forever " .. string.lower(slot.label) .. " collection.",
                slot.stat,
                target,
                slot.key,
                false
            )
        end
    end

    for _, target in ipairs(BuildTransmogMilestones(TRANSMOG_TOTAL_MAX)) do
        Add(
            "TRANSMOG_APPEARANCE_TOTAL_" .. target,
            "Interface\\Icons\\INV_Chest_Cloth_17",
            "Wardrobe Collection: " .. target .. " Collected",
            "Collect " .. target .. " unique armor appearances across all armor slots.",
            "transmogTotal",
            target,
            nil,
            true
        )
    end

    return added
end

function API.AttachAchievements(achievementList)
    if type(achievementList) ~= "table" then return 0 end
    API._transmogAchievementList = achievementList

    local snapshot = ReadNativeTransmogCollection()
    if not snapshot then return 0 end

    ApplyNativeTransmogStats(snapshot)
    local added = AddTransmogAchievements(achievementList)

    if type(CheckAchievements) == "function" and type(ForeverPrestigeDB) == "table" then
        pcall(CheckAchievements, ForeverPrestigeDB)
    end
    return added
end

function API.RefreshTransmogCollection()
    local achievementList = API._transmogAchievementList
    if type(achievementList) ~= "table" then return false end

    local snapshot = ReadNativeTransmogCollection()
    if not snapshot then return false end

    ApplyNativeTransmogStats(snapshot)
    AddTransmogAchievements(achievementList)

    if type(CheckAchievements) == "function" and type(ForeverPrestigeDB) == "table" then
        pcall(CheckAchievements, ForeverPrestigeDB)
    end
    if type(RefreshPrestigeUI) == "function" then
        pcall(RefreshPrestigeUI)
    end
    return true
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

local PROFESSION_NAMES = {
    ["alchemy"] = true, ["blacksmithing"] = true, ["cooking"] = true,
    ["enchanting"] = true, ["engineering"] = true, ["first aid"] = true,
    ["fishing"] = true, ["herbalism"] = true, ["inscription"] = true,
    ["jewelcrafting"] = true, ["leatherworking"] = true, ["mining"] = true,
    ["skinning"] = true, ["tailoring"] = true, ["archaeology"] = true,
    ["lockpicking"] = true,
}

local function RecordKnownMounts()
    if type(GetNumCompanions) ~= "function" or type(GetCompanionInfo) ~= "function" then return 0 end
    local ok, count = pcall(GetNumCompanions, "MOUNT")
    if not ok then return 0 end
    local added = 0
    for index = 1, tonumber(count) or 0 do
        local infoOK, creatureID, name, spellID, _, _, mountType =
            pcall(GetCompanionInfo, "MOUNT", index)
        if infoOK and ValidID(creatureID) then
            local metadata = {
                name = type(name) == "string" and name or nil,
                spellID = ValidID(spellID),
                mountType = tonumber(mountType),
            }
            if API.RecordID("mounts", creatureID, metadata) then added = added + 1 end
            if spellID then API.RecordID("spells", spellID) end
        end
    end
    return added
end

local function RecordKnownPets()
    local added = 0
    -- Classic vanity companions are exposed separately from battle pets.
    if type(GetNumCompanions) == "function" and type(GetCompanionInfo) == "function" then
        local ok, count = pcall(GetNumCompanions, "CRITTER")
        if ok then
            for index = 1, tonumber(count) or 0 do
                local infoOK, creatureID, name, spellID = pcall(GetCompanionInfo, "CRITTER", index)
                if infoOK and ValidID(creatureID) then
                    if API.RecordID("pets", creatureID, {
                        name = type(name) == "string" and name or nil,
                        spellID = ValidID(spellID),
                        source = "companion",
                    }) then added = added + 1 end
                    if spellID then API.RecordID("spells", spellID) end
                end
            end
        end
    end

    -- Battle-pet journal exposes owned pet GUIDs; resolve each to its species ID.
    if type(C_PetJournal) == "table"
        and type(C_PetJournal.GetOwnedPetIDs) == "function"
        and type(C_PetJournal.GetPetInfoByPetID) == "function" then
        local ok, petIDs = pcall(C_PetJournal.GetOwnedPetIDs)
        if ok and type(petIDs) == "table" then
            for _, petID in ipairs(petIDs) do
                local petOK, speciesID, customName, level, _, _, _, speciesName =
                    pcall(C_PetJournal.GetPetInfoByPetID, petID)
                if petOK and ValidID(speciesID) then
                    if API.RecordID("pets", speciesID, {
                        name = type(speciesName) == "string" and speciesName
                            or (type(customName) == "string" and customName or nil),
                        speciesID = ValidID(speciesID),
                        level = tonumber(level),
                        source = "battle-pet",
                    }) then added = added + 1 end
                end
            end
        end
    end
    return added
end

local function RecordKnownSkillsAndProfessions()
    if type(C_SkillInfo) ~= "table"
        or type(C_SkillInfo.GetNumSkillLines) ~= "function"
        or type(C_SkillInfo.GetSkillLineInfo) ~= "function" then return 0 end

    local ok, count = pcall(C_SkillInfo.GetNumSkillLines)
    if not ok then return 0 end
    local added = 0
    for index = 1, tonumber(count) or 0 do
        local infoOK, info = pcall(C_SkillInfo.GetSkillLineInfo, index)
        if infoOK and type(info) == "table" and not info.isHeader then
            local skillID = ValidID(info.skillID)
            if skillID then
                local metadata = {
                    name = type(info.name) == "string" and info.name or nil,
                    rank = tonumber(info.rank),
                    maxRank = tonumber(info.maxRank),
                }
                if API.RecordID("skills", skillID, metadata) then added = added + 1 end
                local normalizedName = type(info.name) == "string"
                    and string.lower(info.name) or ""
                if PROFESSION_NAMES[normalizedName] then
                    API.RecordID("professions", skillID, {
                        name = info.name,
                        skillLine = skillID,
                    })
                end
            end
        end
    end
    return added
end

local function RecordKnownProfessionRecipes()
    if type(C_TradeSkillUI) ~= "table"
        or type(C_TradeSkillUI.GetAllProfessionTradeSkillLines) ~= "function"
        or type(C_TradeSkillUI.GetProfessionInfoBySkillLineID) ~= "function"
        or type(C_TradeSkillUI.GetProfessionSpells) ~= "function" then return 0 end

    local ok, skillLines = pcall(C_TradeSkillUI.GetAllProfessionTradeSkillLines)
    if not ok or type(skillLines) ~= "table" then return 0 end
    local added = 0
    for _, skillLineID in ipairs(skillLines) do
        skillLineID = ValidID(skillLineID)
        if skillLineID then
            local infoOK, info = pcall(C_TradeSkillUI.GetProfessionInfoBySkillLineID, skillLineID)
            if infoOK and type(info) == "table" then
                local professionID = ValidID(info.professionID)
                if professionID then
                    API.RecordID("professions", professionID, {
                        name = type(info.professionName) == "string" and info.professionName or nil,
                        skillLine = skillLineID,
                    })
                    local spellsOK, recipeIDs = pcall(
                        C_TradeSkillUI.GetProfessionSpells, professionID, skillLineID
                    )
                    if spellsOK and type(recipeIDs) == "table" then
                        for _, recipeID in ipairs(recipeIDs) do
                            if API.RecordID("recipes", recipeID, {
                                profession = professionID,
                                skillLine = skillLineID,
                            }) then added = added + 1 end
                        end
                    end
                end
            end
        end
    end

    -- Some client builds expose the currently loaded recipe set directly.
    if type(C_TradeSkillUI.GetAllRecipeIDs) == "function" then
        local recipeOK, recipeIDs = pcall(C_TradeSkillUI.GetAllRecipeIDs)
        if recipeOK and type(recipeIDs) == "table" then
            for _, recipeID in ipairs(recipeIDs) do
                if API.RecordID("recipes", recipeID) then added = added + 1 end
            end
        end
    end
    return added
end

local function RecordKnownFactions()
    if type(C_Reputation) ~= "table"
        or type(C_Reputation.GetNumFactions) ~= "function"
        or type(C_Reputation.GetFactionDataByIndex) ~= "function" then return 0 end
    local ok, count = pcall(C_Reputation.GetNumFactions)
    if not ok then return 0 end
    local added = 0
    for index = 1, tonumber(count) or 0 do
        local infoOK, info = pcall(C_Reputation.GetFactionDataByIndex, index)
        if infoOK and type(info) == "table" and ValidID(info.factionID) then
            if API.RecordID("factions", info.factionID, {
                name = type(info.name) == "string" and info.name or nil,
                reaction = tonumber(info.reaction),
                currentStanding = tonumber(info.currentStanding),
                currentReactionThreshold = tonumber(info.currentReactionThreshold),
                nextReactionThreshold = tonumber(info.nextReactionThreshold),
            }) then added = added + 1 end
        end
    end
    return added
end

local function RecordSeenCreatureGUID(guid, unit)
    local id = CreatureIDFromGUID(guid)
    if not id then return false end
    local metadata = {}
    if unit and type(UnitName) == "function" then
        local ok, name = pcall(UnitName, unit)
        if ok and type(name) == "string" then metadata.name = name end
    end
    if unit and type(UnitLevel) == "function" then
        local ok, level = pcall(UnitLevel, unit)
        if ok and tonumber(level) and tonumber(level) > 0 then metadata.level = tonumber(level) end
    end
    if unit and type(UnitClassification) == "function" then
        local ok, classification = pcall(UnitClassification, unit)
        if ok and type(classification) == "string" then metadata.classification = classification end
    end
    return API.RecordID("seenCreatures", id, metadata)
end

local function RecordSeenCreature(unit)
    if type(UnitGUID) ~= "function" then return false end
    local ok, guid = pcall(UnitGUID, unit)
    return ok and RecordSeenCreatureGUID(guid, unit) or false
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
        "NEW_MOUNT_ADDED",
        "NEW_PET_ADDED",
        "PET_JOURNAL_LIST_UPDATE",
        "SKILL_LINES_CHANGED",
        "TRADE_SKILL_SHOW",
        "TRADE_SKILL_LIST_UPDATE",
        "TRADE_SKILL_CLOSE",
        "FACTION_STANDING_CHANGED",
        "UPDATE_FACTION",
        "PLAYER_TARGET_CHANGED",
        "UPDATE_MOUSEOVER_UNIT",
        "NAME_PLATE_UNIT_ADDED",
        "PLAYER_EQUIPMENT_CHANGED",
        "PLAYER_ENTERING_WORLD",
        "TRANSMOG_COLLECTION_UPDATED",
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
                    RecordKnownMounts()
                    RecordKnownPets()
                    RecordKnownSkillsAndProfessions()
                    RecordKnownProfessionRecipes()
                    RecordKnownFactions()
                    RecordSeenCreature("target")
                    RecordSeenCreature("mouseover")
                    API.RefreshTransmogCollection()
                    C_Timer.After(2, API.RefreshTransmogCollection)
                    C_Timer.After(5, API.RefreshTransmogCollection)
                end)
            else
                GetStore()
                RecordKnownSpells()
                RecordKnownMounts()
                RecordKnownPets()
                RecordKnownSkillsAndProfessions()
                RecordKnownProfessionRecipes()
                RecordKnownFactions()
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
        if id then
            API.RecordID("creatures", id)
            RecordSeenCreatureGUID(targetGUID, "target")
        end

    elseif event == "UNIT_DIED" then
        local guid = ...
        local id = CreatureIDFromGUID(guid)
        if id then
            API.RecordID("creatures", id)
            RecordSeenCreatureGUID(guid, "target")
        end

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

    elseif event == "NEW_MOUNT_ADDED" then
        RecordKnownMounts()

    elseif event == "NEW_PET_ADDED" or event == "PET_JOURNAL_LIST_UPDATE" then
        RecordKnownPets()

    elseif event == "SKILL_LINES_CHANGED" then
        RecordKnownSkillsAndProfessions()
        RecordKnownProfessionRecipes()

    elseif event == "TRADE_SKILL_SHOW" or event == "TRADE_SKILL_LIST_UPDATE" then
        RecordKnownProfessionRecipes()

    elseif event == "FACTION_STANDING_CHANGED" or event == "UPDATE_FACTION" then
        RecordKnownFactions()

    elseif event == "PLAYER_TARGET_CHANGED" then
        RecordSeenCreature("target")

    elseif event == "UPDATE_MOUSEOVER_UNIT" then
        RecordSeenCreature("mouseover")

    elseif event == "NAME_PLATE_UNIT_ADDED" then
        local unit = ...
        RecordSeenCreature(unit)

    elseif event == "BAG_UPDATE" or event == "PLAYER_EQUIPMENT_CHANGED"
        or event == "PLAYER_ENTERING_WORLD" then
        RecordInventory()
        if bankOpen then RecordBankInventory() end
        RecordCurrentZone()
        if event == "PLAYER_ENTERING_WORLD" then
            RecordKnownSpells()
            RecordKnownMounts()
            RecordKnownPets()
            RecordKnownSkillsAndProfessions()
            RecordKnownProfessionRecipes()
            RecordKnownFactions()
            API.RefreshTransmogCollection()
        end

    elseif event == "TRANSMOG_COLLECTION_UPDATED" then
        API.RefreshTransmogCollection()

    elseif event == "ZONE_CHANGED" or event == "ZONE_CHANGED_NEW_AREA" then
        RecordCurrentZone()
    end
end)

frame:RegisterEvent("ADDON_LOADED")

-- Public schema metadata for diagnostics and future feature modules.
API.SchemaVersion = DATA_VERSION
API.Domains = DOMAINS
