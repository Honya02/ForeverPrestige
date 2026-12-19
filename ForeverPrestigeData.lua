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
    if IsSecretValue(id) then return nil end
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

local function IsSecretValue(value)
    if type(issecretvalue) ~= "function" then return false end
    local ok, secret = pcall(issecretvalue, value)
    return not ok or secret == true
end

local function ValidID(value)
    if IsSecretValue(value) then return nil end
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
            "Collect " .. target .. " unique appearances across all armor and weapon slots.",
            "transmogTotal",
            target,
            nil,
            true
        )
    end

    return added
end




local PET_SPECIES_CATALOG
local PET_SPECIES_CATALOG_READY = false
local RECIPE_CATALOG
local PROFESSION_NAME_BY_SKILL_LINE = {
    [129] = "First Aid",
    [164] = "Blacksmithing",
    [165] = "Leatherworking",
    [171] = "Alchemy",
    [182] = "Herbalism",
    [185] = "Cooking",
    [186] = "Mining",
    [197] = "Tailoring",
    [202] = "Engineering",
    [333] = "Enchanting",
    [356] = "Fishing",
    [393] = "Skinning",
}
local PROFESSION_ICON_BY_SKILL_LINE = {
    [129] = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",
    [164] = "Interface\\Icons\\Trade_BlackSmithing",
    [165] = "Interface\\Icons\\Trade_LeatherWorking",
    [171] = "Interface\\Icons\\Trade_Alchemy",
    [182] = "Interface\\Icons\\Trade_Herbalism",
    [185] = "Interface\\Icons\\INV_Misc_Food_15",
    [186] = "Interface\\Icons\\Trade_Mining",
    [197] = "Interface\\Icons\\Trade_Tailoring",
    [202] = "Interface\\Icons\\Trade_Engineering",
    [333] = "Interface\\Icons\\Trade_Engraving",
    [356] = "Interface\\Icons\\Trade_Fishing",
    [393] = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
}

local function ReadNativeMountCollection()
    local journal = C_MountJournal
    if type(journal) ~= "table"
        or type(journal.GetMountIDs) ~= "function"
        or type(journal.GetMountInfoByID) ~= "function" then
        return nil
    end

    local ok, mountIDs = pcall(journal.GetMountIDs)
    if not ok or type(mountIDs) ~= "table" then return nil end

    local store = GetStore()
    local historical = store and store.ids.mounts or {}
    local collectedIDs, maximum = {}, 0
    for _, mountID in ipairs(mountIDs) do
        mountID = ValidID(mountID)
        if mountID then
            local infoOK, name, spellID, _, _, _, _, _, _, _, isCollected =
                pcall(journal.GetMountInfoByID, mountID)
            if infoOK then
                maximum = maximum + 1
                if isCollected == true then
                    collectedIDs[mountID] = true
                    API.RecordID("mounts", mountID, {
                        name = type(name) == "string" and name or nil,
                        spellID = ValidID(spellID),
                    })
                end
            end
        end
    end

    -- Saved IDs are lifetime discoveries; do not erase progress if a mount
    -- later becomes unavailable or is removed from the current journal.
    for rawID in pairs(historical) do
        local mountID = ValidID(rawID)
        if mountID then collectedIDs[mountID] = true end
    end

    local collected = 0
    for _ in pairs(collectedIDs) do collected = collected + 1 end
    maximum = math.max(maximum, collected)
    if maximum <= 0 then return nil end
    return { collected = collected, maximum = maximum }
end

local PET_SPECIES_CATALOG_BUILDING = false

local function BuildPetSpeciesCatalog()
    if PET_SPECIES_CATALOG_READY then return PET_SPECIES_CATALOG end
    if PET_SPECIES_CATALOG_BUILDING then return nil end

    local journal = C_PetJournal
    if type(journal) ~= "table"
        or type(journal.GetPetInfoTableBySpeciesID) ~= "function"
        or type(NorgannonDB) ~= "table"
        or type(NorgannonDB.npcs) ~= "table" then
        return nil
    end

    local candidates = {}
    for rawID in pairs(NorgannonDB.npcs) do
        local speciesID = ValidID(rawID)
        if speciesID then candidates[#candidates + 1] = speciesID end
    end
    table.sort(candidates)

    local catalog = {}
    local index = 1
    PET_SPECIES_CATALOG_BUILDING = true

    local function ProcessBatch()
        local last = math.min(index + 299, #candidates)
        for candidateIndex = index, last do
            local speciesID = candidates[candidateIndex]
            local ok, info = pcall(journal.GetPetInfoTableBySpeciesID, speciesID)
            if ok and type(info) == "table" and info.obtainable == true then
                catalog[speciesID] = true
            end
        end
        index = last + 1

        if index <= #candidates then
            if C_Timer and type(C_Timer.After) == "function" then
                C_Timer.After(0, ProcessBatch)
            else
                while index <= #candidates do ProcessBatch() end
            end
            return
        end

        PET_SPECIES_CATALOG = catalog
        PET_SPECIES_CATALOG_READY = true
        PET_SPECIES_CATALOG_BUILDING = false
        if type(API.RefreshCollectionAchievements) == "function" then
            API.RefreshCollectionAchievements()
        end
    end

    if C_Timer and type(C_Timer.After) == "function" then
        C_Timer.After(0, ProcessBatch)
    else
        ProcessBatch()
    end
    return nil
end

local function ReadNativePetCollection()
    local journal = C_PetJournal
    if type(journal) ~= "table"
        or type(journal.GetOwnedPetIDs) ~= "function"
        or type(journal.GetPetInfoTableByPetID) ~= "function" then
        return nil
    end

    local catalog = BuildPetSpeciesCatalog()
    if type(catalog) ~= "table" then return nil end

    local ok, petIDs = pcall(journal.GetOwnedPetIDs)
    if not ok or type(petIDs) ~= "table" then return nil end

    local ownedSpecies = {}
    for _, petID in ipairs(petIDs) do
        local infoOK, info = pcall(journal.GetPetInfoTableByPetID, petID)
        if infoOK and type(info) == "table" then
            local speciesID = ValidID(info.speciesID)
            if speciesID and catalog[speciesID] then
                ownedSpecies[speciesID] = true
                API.RecordID("pets", speciesID, {
                    name = type(info.name) == "string" and info.name or nil,
                    speciesID = speciesID,
                    level = tonumber(info.petLevel),
                    source = "battle-pet",
                })
            end
        end
    end

    -- Legacy vanity companions are not part of the battle-pet GUID list.
    if type(GetNumCompanions) == "function" and type(GetCompanionInfo) == "function" then
        local companionOK, companionCount = pcall(GetNumCompanions, "CRITTER")
        if companionOK then
            for index = 1, tonumber(companionCount) or 0 do
                local infoOK, creatureID, name, spellID =
                    pcall(GetCompanionInfo, "CRITTER", index)
                creatureID = infoOK and ValidID(creatureID) or nil
                if creatureID then
                    if catalog[creatureID] then ownedSpecies[creatureID] = true end
                    API.RecordID("pets", creatureID, {
                        name = type(name) == "string" and name or nil,
                        spellID = ValidID(spellID),
                        source = "companion",
                    })
                end
            end
        end
    end

    local store = GetStore()
    for rawID in pairs(store and store.ids.pets or {}) do
        local speciesID = ValidID(rawID)
        if speciesID and catalog[speciesID] then ownedSpecies[speciesID] = true end
    end

    local collected, maximum = 0, 0
    for speciesID in pairs(catalog) do
        maximum = maximum + 1
        if ownedSpecies[speciesID] then collected = collected + 1 end
    end
    if maximum <= 0 then return nil end
    return { collected = collected, maximum = maximum }
end

local function BuildRecipeCatalog()
    if RECIPE_CATALOG then return RECIPE_CATALOG end
    if type(NorgannonDB) ~= "table" or type(NorgannonDB.recipes) ~= "table" then
        return nil
    end

    local catalog = { byID = {}, maximumBySkill = {}, totalMaximum = 0 }
    for rawID, record in pairs(NorgannonDB.recipes) do
        local recipeID = ValidID(rawID)
        local skillLineID = type(record) == "table" and ValidID(record.skill) or nil
        if recipeID then
            catalog.byID[recipeID] = skillLineID or 0
            catalog.totalMaximum = catalog.totalMaximum + 1
            if skillLineID then
                catalog.maximumBySkill[skillLineID] = (catalog.maximumBySkill[skillLineID] or 0) + 1
            end
        end
    end
    if catalog.totalMaximum <= 0 then return nil end
    RECIPE_CATALOG = catalog
    return catalog
end

local function ProfessionNameForSkillLine(skillLineID)
    local name = PROFESSION_NAME_BY_SKILL_LINE[skillLineID]
    local tradeskill = C_TradeSkillUI
    if type(tradeskill) == "table" then
        if type(tradeskill.GetProfessionInfoBySkillLineID) == "function" then
            local ok, info = pcall(tradeskill.GetProfessionInfoBySkillLineID, skillLineID)
            if ok and type(info) == "table"
                and type(info.professionName) == "string" and info.professionName ~= "" then
                name = info.professionName
            end
        end
        if (not name or name == "") and type(tradeskill.GetTradeSkillDisplayName) == "function" then
            local ok, displayName = pcall(tradeskill.GetTradeSkillDisplayName, skillLineID)
            if ok and type(displayName) == "string" and displayName ~= "" then
                name = displayName
            end
        end
    end
    return name
end

local function IsRecipeSpellKnown(recipeID, tradeskill)
    if type(IsPlayerSpell) == "function" then
        local ok, known = pcall(IsPlayerSpell, recipeID)
        if ok and known == true then return true end
    end
    if type(IsSpellKnown) == "function" then
        local ok, known = pcall(IsSpellKnown, recipeID)
        if ok and known == true then return true end
    end
    if type(tradeskill) == "table" and type(tradeskill.GetRecipeInfo) == "function" then
        local ok, info = pcall(tradeskill.GetRecipeInfo, recipeID)
        if ok and type(info) == "table" and info.learned == true then return true end
    end
    return false
end

local function ReadRecipeCollection()
    local catalog = BuildRecipeCatalog()
    local store = GetStore()
    if not catalog or not store then return nil end

    local tradeskill = C_TradeSkillUI
    local knownRecipeIDs = {}

    -- The spellbook tracker has already accumulated recipe spell IDs over time.
    -- Keep those lifetime records even if a profession or recipe is later lost.
    for rawID in pairs(store.ids.spells or {}) do
        local recipeID = ValidID(rawID)
        if recipeID and catalog.byID[recipeID] ~= nil then
            knownRecipeIDs[recipeID] = true
            API.RecordID("recipes", recipeID, {
                skillLine = catalog.byID[recipeID] > 0 and catalog.byID[recipeID] or nil,
                source = "spellbook-history",
            })
        end
    end
    for rawID in pairs(store.ids.recipes or {}) do
        local recipeID = ValidID(rawID)
        if recipeID and catalog.byID[recipeID] ~= nil then
            knownRecipeIDs[recipeID] = true
        end
    end

    -- Backfill every recipe from NorgannonDB directly against the player's
    -- known spellbook. Do not depend on the currently-open profession UI.
    for recipeID in pairs(catalog.byID) do
        if IsRecipeSpellKnown(recipeID, tradeskill) then
            knownRecipeIDs[recipeID] = true
            API.RecordID("recipes", recipeID, {
                skillLine = catalog.byID[recipeID] > 0 and catalog.byID[recipeID] or nil,
                source = "known-recipe-spell",
            })
        end
    end

    -- The native profession API is an additional source, not the only source.
    if type(tradeskill) == "table"
        and type(tradeskill.GetAllProfessionTradeSkillLines) == "function"
        and type(tradeskill.GetProfessionInfoBySkillLineID) == "function"
        and type(tradeskill.GetProfessionSpells) == "function" then
        local ok, skillLines = pcall(tradeskill.GetAllProfessionTradeSkillLines)
        if ok and type(skillLines) == "table" then
            for _, rawSkillLineID in ipairs(skillLines) do
                local skillLineID = ValidID(rawSkillLineID)
                if skillLineID then
                    local infoOK, info = pcall(tradeskill.GetProfessionInfoBySkillLineID, skillLineID)
                    local professionID = infoOK and type(info) == "table"
                        and ValidID(info.professionID) or nil
                    if professionID then
                        local spellsOK, recipeIDs =
                            pcall(tradeskill.GetProfessionSpells, professionID, skillLineID)
                        if spellsOK and type(recipeIDs) == "table" then
                            for _, rawRecipeID in ipairs(recipeIDs) do
                                local recipeID = ValidID(rawRecipeID)
                                if recipeID and catalog.byID[recipeID] ~= nil then
                                    knownRecipeIDs[recipeID] = true
                                    API.RecordID("recipes", recipeID, {
                                        profession = professionID,
                                        skillLine = skillLineID,
                                        source = "profession-api",
                                    })
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    local collectedBySkill, collectedTotal = {}, 0
    for recipeID in pairs(knownRecipeIDs) do
        collectedTotal = collectedTotal + 1
        local skillLineID = catalog.byID[recipeID]
        if skillLineID and skillLineID > 0 then
            collectedBySkill[skillLineID] = (collectedBySkill[skillLineID] or 0) + 1
        end
    end

    local names = {}
    for skillLineID in pairs(catalog.maximumBySkill) do
        names[skillLineID] = ProfessionNameForSkillLine(skillLineID)
    end

    return {
        collected = collectedTotal,
        maximum = catalog.totalMaximum,
        collectedBySkill = collectedBySkill,
        maximumBySkill = catalog.maximumBySkill,
        names = names,
    }
end
local function ReadReputationCollection()
    local reputation = C_Reputation
    local store = GetStore()
    if not store then return nil end

    if type(reputation) == "table"
        and type(reputation.GetNumFactions) == "function"
        and type(reputation.GetFactionDataByIndex) == "function" then
        local ok, count = pcall(reputation.GetNumFactions)
        if ok then
            for index = 1, tonumber(count) or 0 do
                local infoOK, info = pcall(reputation.GetFactionDataByIndex, index)
                if infoOK and type(info) == "table" and not info.isHeader then
                    local factionID = ValidID(info.factionID)
                    if factionID then
                        local key = tostring(factionID)
                        local previous = store.metadata["factions:" .. key] or {}
                        local reaction = tonumber(info.reaction) or 0
                        local highestReaction = math.max(
                            tonumber(previous.highestReaction) or tonumber(previous.reaction) or 0,
                            reaction
                        )
                        API.RecordID("factions", factionID, {
                            name = type(info.name) == "string" and info.name or previous.name,
                            reaction = reaction,
                            highestReaction = highestReaction,
                            currentStanding = tonumber(info.currentStanding),
                            currentReactionThreshold = tonumber(info.currentReactionThreshold),
                            nextReactionThreshold = tonumber(info.nextReactionThreshold),
                        })
                    end
                end
            end
        end
    end

    local snapshot = {
        maximum = 0,
        friendly = 0,
        honored = 0,
        revered = 0,
        exalted = 0,
    }
    for rawID in pairs(store.ids.factions or {}) do
        local factionID = ValidID(rawID)
        if factionID then
            snapshot.maximum = snapshot.maximum + 1
            local metadata = store.metadata["factions:" .. tostring(factionID)] or {}
            local highestReaction = tonumber(metadata.highestReaction)
                or tonumber(metadata.reaction) or 0
            if highestReaction >= 5 then snapshot.friendly = snapshot.friendly + 1 end
            if highestReaction >= 6 then snapshot.honored = snapshot.honored + 1 end
            if highestReaction >= 7 then snapshot.revered = snapshot.revered + 1 end
            if highestReaction >= 8 then snapshot.exalted = snapshot.exalted + 1 end
        end
    end

    if snapshot.maximum <= 0 then return nil end
    return snapshot
end
local function AddCollectionMilestones(achievementList, idPrefix, label, description,
    stat, maximum, icon, group, overall, subgroup)
    local added = 0
    for _, target in ipairs(BuildTransmogMilestones(maximum)) do
        local id = idPrefix .. target
        local exists = false
        for _, current in ipairs(achievementList) do
            if current.id == id then exists = true break end
        end
        if not exists then
            achievementList[#achievementList + 1] = {
                id = id,
                icon = icon,
                category = "Collection",
                name = label .. ": " .. target,
                description = description .. " (" .. target .. ").",
                type = "stat",
                stat = stat,
                target = target,
                collectionGroup = group,
                collectionOverall = overall and true or nil,
                collectionSubgroup = subgroup,
                reward = math.max(1000, target * 100),
            }
            added = added + 1
        end
    end
    return added
end

local function AddExtendedCollectionAchievements(achievementList, snapshot)
    local added = 0
    local function AddMilestones(prefix, label, description, stat, maximum, icon, group, overall, subgroup)
        added = added + AddCollectionMilestones(
            achievementList, prefix, label, description, stat, maximum, icon, group, overall, subgroup
        )
    end

    if snapshot.mounts then
        AddMilestones(
            "COLLECTION_MOUNTS_", "Mount Collector",
            "Collect unique mounts in your WoW Forever mount journal",
            "collectionMounts", snapshot.mounts.maximum,
            "Interface\\Icons\\Ability_Mount_RidingHorse", "Mounts"
        )
    end

    if snapshot.pets then
        AddMilestones(
            "COLLECTION_PETS_", "Pet Collector",
            "Collect unique obtainable pet species and vanity companions",
            "collectionPets", snapshot.pets.maximum,
            "Interface\\Icons\\INV_Box_PetCarrier_01", "Pets"
        )
    end

    if snapshot.recipes then
        AddMilestones(
            "COLLECTION_RECIPES_", "Recipe Collector",
            "Learn unique recipes from the WoW Forever profession database",
            "collectionRecipesTotal", snapshot.recipes.maximum,
            "Interface\\Icons\\Trade_Engineering", "Tradecrafts"
        )
        for skillLineID, maximum in pairs(snapshot.recipes.maximumBySkill) do
            local professionName = snapshot.recipes.names[skillLineID]
            if professionName and professionName ~= "" then
                AddMilestones(
                    "COLLECTION_RECIPE_" .. skillLineID .. "_",
                    professionName .. " Recipes",
                    "Learn unique " .. professionName .. " recipes",
                    "collectionRecipes_" .. skillLineID,
                    maximum,
                    PROFESSION_ICON_BY_SKILL_LINE[skillLineID] or "Interface\\Icons\\Trade_Engineering",
                    "Tradecrafts", false, professionName
                )
            end
        end
    end

    if snapshot.reputation then
        local reputation = snapshot.reputation
        AddMilestones(
            "COLLECTION_FACTIONS_", "Faction Explorer",
            "Discover factions in the WoW Forever reputation panel",
            "collectionFactions", reputation.maximum,
            "Interface\\Icons\\Achievement_Reputation_08", "Reputation"
        )
        local tiers = {
            { key = "friendly", label = "Friendly Factions", stat = "collectionRepFriendly" },
            { key = "honored", label = "Honored Factions", stat = "collectionRepHonored" },
            { key = "revered", label = "Revered Factions", stat = "collectionRepRevered" },
            { key = "exalted", label = "Exalted Factions", stat = "collectionRepExalted" },
        }
        for _, tier in ipairs(tiers) do
            AddMilestones(
                "COLLECTION_REPUTATION_" .. string.upper(tier.key) .. "_",
                tier.label,
                "Reach at least " .. string.lower(tier.key) .. " with unique factions",
                tier.stat,
                reputation.maximum,
                "Interface\\Icons\\Achievement_Reputation_08",
                "Reputation"
            )
        end
    end

    if snapshot.overall then
        AddMilestones(
            "COLLECTION_TOTAL_", "Grand Collector",
            "Collect unique armor and weapon appearances, mounts, pet species and profession recipes",
            "collectionOverall", snapshot.overall.maximum,
            "Interface\\Icons\\INV_Misc_Trophy_02", "Overall", true
        )
    end

    return added
end

function API.RefreshCollectionAchievements()
    local achievementList = API._collectionAchievementList or API._transmogAchievementList
    if type(achievementList) ~= "table" then return false end

    local snapshot = {}
    local transmog = ReadNativeTransmogCollection()
    if transmog then
        ApplyNativeTransmogStats(transmog)
        snapshot.transmog = transmog
    end

    snapshot.mounts = ReadNativeMountCollection()
    snapshot.pets = ReadNativePetCollection()
    snapshot.recipes = ReadRecipeCollection()
    snapshot.reputation = ReadReputationCollection()

    local stats = type(ForeverPrestigeDB) == "table" and ForeverPrestigeDB.stats
    if stats then
        if snapshot.mounts then stats.collectionMounts = snapshot.mounts.collected end
        if snapshot.pets then stats.collectionPets = snapshot.pets.collected end
        if snapshot.recipes then
            stats.collectionRecipesTotal = snapshot.recipes.collected
            for skillLineID in pairs(snapshot.recipes.maximumBySkill) do
                stats["collectionRecipes_" .. skillLineID] =
                    snapshot.recipes.collectedBySkill[skillLineID] or 0
            end
        end
        if snapshot.reputation then
            stats.collectionFactions = snapshot.reputation.maximum
            stats.collectionRepFriendly = snapshot.reputation.friendly
            stats.collectionRepHonored = snapshot.reputation.honored
            stats.collectionRepRevered = snapshot.reputation.revered
            stats.collectionRepExalted = snapshot.reputation.exalted
        end
    end

    local overallCollected, overallMaximum = 0, 0
    if snapshot.transmog then
        overallCollected = overallCollected + snapshot.transmog.totalCollected
        overallMaximum = overallMaximum + snapshot.transmog.totalMaximum
    end
    for _, key in ipairs({ "mounts", "pets", "recipes" }) do
        local item = snapshot[key]
        if item then
            overallCollected = overallCollected + item.collected
            overallMaximum = overallMaximum + item.maximum
        end
    end
    if overallMaximum > 0 then
        snapshot.overall = { collected = overallCollected, maximum = overallMaximum }
        if stats then stats.collectionOverall = overallCollected end
    end

    local added = 0
    if snapshot.transmog then added = added + AddTransmogAchievements(achievementList) end
    added = added + AddExtendedCollectionAchievements(achievementList, snapshot)

    if type(CheckAchievements) == "function" and type(ForeverPrestigeDB) == "table" then
        pcall(CheckAchievements, ForeverPrestigeDB)
    end
    if type(RefreshPrestigeUI) == "function" then
        pcall(RefreshPrestigeUI)
    end
    return added > 0 or snapshot.transmog ~= nil
end

function API.AttachAchievements(achievementList)
    if type(achievementList) ~= "table" then return 0 end
    API._collectionAchievementList = achievementList
    API._transmogAchievementList = achievementList
    local before = #achievementList
    API.RefreshCollectionAchievements()
    return #achievementList - before
end

function API.RefreshTransmogCollection()
    return API.RefreshCollectionAchievements()
end


-- Public API: other addon modules can register any future ID-backed activity.
function API.RecordID(domain, value, metadata)
    if not DOMAINS[domain] then return false, "unknown domain" end
    local id = ValidID(value)
    if not id then return false, "invalid ID" end
    local store = GetStore()
    if not store then return false, "profile unavailable" end

    local key = tostring(id)
    if store.ids[domain][key] then
        if domain == "factions" and type(metadata) == "table" then
            local safe = {}
            for k, v in pairs(metadata) do
                local kind = type(v)
                if not IsSecretValue(k) and not IsSecretValue(v)
                    and type(k) == "string"
                    and (kind == "string" or kind == "number" or kind == "boolean") then
                    safe[k] = v
                end
            end
            if next(safe) then store.metadata[domain .. ":" .. key] = safe end
        end
        return false, "already recorded"
    end

    store.ids[domain][key] = true
    store.counts[domain] = store.counts[domain] + 1
    metadata = type(metadata) == "table" and metadata or DatabaseMetadata(domain, id)
    if type(metadata) == "table" then
        -- Keep only primitive metadata; never persist client secret values.
        local safe = {}
        for k, v in pairs(metadata) do
            local kind = type(v)
            if not IsSecretValue(k) and not IsSecretValue(v)
                and type(k) == "string"
                and (kind == "string" or kind == "number" or kind == "boolean") then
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
    -- Restricted unit GUIDs must never reach Lua string operations.
    if IsSecretValue(guid) or type(guid) ~= "string" or guid == "" then return nil end
    -- Classic/Forever creature GUID: Creature-0-...-<NPC ID>-...
    local id = guid:match("^Creature%-.-%-(%d+)%-")
        or guid:match("^Vehicle%-.-%-(%d+)%-")
    return ValidID(id)
end

local function ItemIDFromLink(message)
    if IsSecretValue(message) or type(message) ~= "string" then return nil end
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
    local journal = C_MountJournal
    if type(journal) ~= "table"
        or type(journal.GetMountIDs) ~= "function"
        or type(journal.GetMountInfoByID) ~= "function" then return 0 end
    local ok, mountIDs = pcall(journal.GetMountIDs)
    if not ok or type(mountIDs) ~= "table" then return 0 end
    local added = 0
    for _, mountID in ipairs(mountIDs) do
        mountID = ValidID(mountID)
        if mountID then
            local infoOK, name, spellID, _, _, _, _, _, _, _, isCollected =
                pcall(journal.GetMountInfoByID, mountID)
            if infoOK and isCollected == true then
                if API.RecordID("mounts", mountID, {
                    name = type(name) == "string" and name or nil,
                    spellID = ValidID(spellID),
                }) then added = added + 1 end
                if spellID then API.RecordID("spells", spellID) end
            end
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
        and type(C_PetJournal.GetPetInfoTableByPetID) == "function" then
        local ok, petIDs = pcall(C_PetJournal.GetOwnedPetIDs)
        if ok and type(petIDs) == "table" then
            for _, petID in ipairs(petIDs) do
                local petOK, info = pcall(C_PetJournal.GetPetInfoTableByPetID, petID)
                if petOK and type(info) == "table" and ValidID(info.speciesID) then
                    local speciesID = ValidID(info.speciesID)
                    if API.RecordID("pets", speciesID, {
                        name = type(info.name) == "string" and info.name or nil,
                        speciesID = speciesID,
                        level = tonumber(info.petLevel),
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
    local catalog = BuildRecipeCatalog()
    if not catalog then return 0 end

    local added = 0
    local tradeskill = C_TradeSkillUI
    for recipeID, skillLineID in pairs(catalog.byID) do
        if IsRecipeSpellKnown(recipeID, tradeskill) then
            if API.RecordID("recipes", recipeID, {
                skillLine = skillLineID > 0 and skillLineID or nil,
                source = "known-recipe-spell",
            }) then
                added = added + 1
            end
        end
    end

    if type(tradeskill) == "table"
        and type(tradeskill.GetAllProfessionTradeSkillLines) == "function"
        and type(tradeskill.GetProfessionInfoBySkillLineID) == "function" then
        local ok, skillLines = pcall(tradeskill.GetAllProfessionTradeSkillLines)
        if ok and type(skillLines) == "table" then
            for _, rawSkillLineID in ipairs(skillLines) do
                local skillLineID = ValidID(rawSkillLineID)
                if skillLineID then
                    local infoOK, info = pcall(tradeskill.GetProfessionInfoBySkillLineID, skillLineID)
                    if infoOK and type(info) == "table" then
                        local professionID = ValidID(info.professionID)
                        if professionID then
                            API.RecordID("professions", professionID, {
                                name = type(info.professionName) == "string" and info.professionName or nil,
                                skillLine = skillLineID,
                            })
                        end
                    end
                end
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
            local factionID = ValidID(info.factionID)
            local key = tostring(factionID)
            local store = GetStore()
            local previous = store and store.metadata["factions:" .. key] or {}
            local reaction = tonumber(info.reaction) or 0
            local highestReaction = math.max(
                tonumber(previous.highestReaction) or tonumber(previous.reaction) or 0,
                reaction
            )
            if API.RecordID("factions", factionID, {
                name = type(info.name) == "string" and info.name or nil,
                reaction = reaction,
                highestReaction = highestReaction,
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
        if ok and not IsSecretValue(name) and type(name) == "string" then
            metadata.name = name
        end
    end
    if unit and type(UnitLevel) == "function" then
        local ok, level = pcall(UnitLevel, unit)
        if ok and not IsSecretValue(level) then
            local numericLevel = tonumber(level)
            if numericLevel and numericLevel > 0 then metadata.level = numericLevel end
        end
    end
    if unit and type(UnitClassification) == "function" then
        local ok, classification = pcall(UnitClassification, unit)
        if ok and not IsSecretValue(classification)
            and type(classification) == "string" then
            metadata.classification = classification
        end
    end
    return API.RecordID("seenCreatures", id, metadata)
end

local function RecordSeenCreature(unit)
    if type(UnitGUID) ~= "function" then return false end
    local ok, guid = pcall(UnitGUID, unit)
    if not ok or IsSecretValue(guid) then return false end
    return RecordSeenCreatureGUID(guid, unit)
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
        "COMPANION_LEARNED",
        "COMPANION_UNLEARNED",
        "COMPANION_UPDATE",
        "PET_JOURNAL_PET_DELETED",
        "PET_JOURNAL_PET_REVOKED",
        "PET_JOURNAL_PET_RESTORED",
        "NEW_RECIPE_LEARNED",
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
                    API.RefreshCollectionAchievements()
                    C_Timer.After(2, API.RefreshCollectionAchievements)
                    C_Timer.After(5, API.RefreshCollectionAchievements)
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
        if not IsSecretValue(success) and tonumber(success) == 1 then
            local safeName = not IsSecretValue(encounterName) and type(encounterName) == "string"
                and encounterName or nil
            local safeDifficulty = not IsSecretValue(difficultyID) and tonumber(difficultyID) or nil
            local safeGroupSize = not IsSecretValue(groupSize) and tonumber(groupSize) or nil
            API.RecordID("bosses", encounterID, {
                name = safeName,
                difficulty = safeDifficulty,
                groupSize = safeGroupSize,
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
        API.RefreshCollectionAchievements()

    elseif event == "NEW_PET_ADDED" or event == "PET_JOURNAL_LIST_UPDATE"
        or event == "COMPANION_LEARNED" or event == "COMPANION_UNLEARNED"
        or event == "COMPANION_UPDATE" or event == "PET_JOURNAL_PET_DELETED"
        or event == "PET_JOURNAL_PET_REVOKED" or event == "PET_JOURNAL_PET_RESTORED" then
        RecordKnownPets()
        API.RefreshCollectionAchievements()

    elseif event == "SKILL_LINES_CHANGED" then
        RecordKnownSkillsAndProfessions()
        RecordKnownProfessionRecipes()
        API.RefreshCollectionAchievements()

    elseif event == "TRADE_SKILL_SHOW" or event == "TRADE_SKILL_LIST_UPDATE"
        or event == "NEW_RECIPE_LEARNED" then
        RecordKnownProfessionRecipes()
        API.RefreshCollectionAchievements()

    elseif event == "FACTION_STANDING_CHANGED" or event == "UPDATE_FACTION" then
        RecordKnownFactions()
        API.RefreshCollectionAchievements()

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
            API.RefreshCollectionAchievements()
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
