local ADDON_NAME = "ForeverPrestige"

ForeverPrestigeDB = ForeverPrestigeDB or {}

local PREFIX = "|cffd4a84bForeverPrestige|r "

local function Print(message)
    DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. tostring(message))
end

-- =========================================================
-- ACHIEVEMENT DEFINITIONS
-- New achievements are added only to this table.
-- =========================================================

local ACHIEVEMENTS = {
    -- QUESTING
    {
        id = "QUEST_FIRST",
        icon = "Interface\\Icons\\INV_Misc_Note_01",
        category = "Questing",
        name = "First Steps",
        description = "Complete your first unique quest.",
        type = "stat",
        stat = "completedQuests",
        target = 1,
        reward = 10000,
    },
    {
        id = "QUEST_100",
        icon = "Interface\\Icons\\INV_Scroll_02",
        category = "Questing",
        name = "Quest Novice",
        description = "Complete 100 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 100,
        reward = 25000,
    },
    {
        id = "QUEST_250",
        icon = "Interface\\Icons\\INV_Misc_Map_01",
        category = "Questing",
        name = "Quest Adventurer",
        description = "Complete 250 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 250,
        reward = 50000,
    },
    {
        id = "QUEST_500",
        icon = "Interface\\Icons\\INV_Misc_Book_09",
        category = "Questing",
        name = "Quest Veteran",
        description = "Complete 500 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 500,
        reward = 100000,
    },
    {
        id = "QUEST_1000",
        icon = "Interface\\Icons\\INV_Scroll_03",
        category = "Questing",
        name = "Quest Expert",
        description = "Complete 1,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 1000,
        reward = 200000,
    },
    {
        id = "QUEST_2000",
        icon = "Interface\\Icons\\INV_Misc_Book_11",
        category = "Questing",
        name = "Quest Master",
        description = "Complete 2,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 2000,
        reward = 350000,
    },
    {
        id = "QUEST_3500",
        icon = "Interface\\Icons\\Achievement_Quests_Completed_08",
        category = "Questing",
        name = "Quest Champion",
        description = "Complete 3,500 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 3500,
        reward = 500000,
    },
    {
        id = "QUEST_5000",
        icon = "Interface\\Icons\\INV_Misc_Book_07",
        category = "Questing",
        name = "Quest Legend",
        description = "Complete 5,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 5000,
        reward = 750000,
    },
    {
        id = "QUEST_6000",
        icon = "Interface\\Icons\\Achievement_Quests_Completed_07",
        category = "Questing",
        name = "Loremaster of Forever",
        description = "Complete 6,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 6000,
        reward = 1000000,
    },

    -- PRESTIGE
    {
        id = "PRESTIGE_1",
        icon = "Interface\\Icons\\Achievement_Level_10",
        category = "Prestige",
        name = "The Beginning",
        description = "Reach Prestige 1.",
        type = "prestige",
        target = 1,
        reward = 25000,
    },
    {
        id = "PRESTIGE_10",
        icon = "Interface\\Icons\\Achievement_Level_20",
        category = "Prestige",
        name = "Rising Star",
        description = "Reach Prestige 10.",
        type = "prestige",
        target = 10,
        reward = 50000,
    },
    {
        id = "PRESTIGE_50",
        icon = "Interface\\Icons\\Achievement_Level_30",
        category = "Prestige",
        name = "Prestige Veteran",
        description = "Reach Prestige 50.",
        type = "prestige",
        target = 50,
        reward = 100000,
    },
    {
        id = "PRESTIGE_100",
        icon = "Interface\\Icons\\Achievement_Level_40",
        category = "Prestige",
        name = "Prestige Champion",
        description = "Reach Prestige 100.",
        type = "prestige",
        target = 100,
        reward = 200000,
    },
    {
        id = "PRESTIGE_500",
        icon = "Interface\\Icons\\Achievement_Level_50",
        category = "Prestige",
        name = "Prestige Master",
        description = "Reach Prestige 500.",
        type = "prestige",
        target = 500,
        reward = 500000,
    },
    {
        id = "PRESTIGE_1000",
        icon = "Interface\\Icons\\Achievement_Level_60",
        category = "Prestige",
        name = "Prestige Legend",
        description = "Reach Prestige 1,000.",
        type = "prestige",
        target = 1000,
        reward = 1000000,
    },
    {
        id = "PRESTIGE_2500",
        icon = "Interface\\Icons\\Achievement_Level_70",
        category = "Prestige",
        name = "Eternal",
        description = "Reach Prestige 2,500.",
        type = "prestige",
        target = 2500,
        reward = 2500000,
    },
    {
        id = "PRESTIGE_5000",
        icon = "Interface\\Icons\\Achievement_Leader",
        category = "Prestige",
        name = "Beyond Eternity",
        description = "Reach Prestige 5,000.",
        type = "prestige",
        target = 5000,
        reward = 5000000,
    },
    {
        id = "KILLS_100",
        icon = "Interface\\Icons\\Ability_MeleeDamage",
        category = "Combat",
        name = "Slayer 100",
        description = "Defeat 100 creatures.",
        type = "stat",
        stat = "kills",
        target = 100,
        reward = 10000,
    },
    {
        id = "KILLS_500",
        icon = "Interface\\Icons\\Ability_Warrior_BattleShout",
        category = "Combat",
        name = "Slayer 500",
        description = "Defeat 500 creatures.",
        type = "stat",
        stat = "kills",
        target = 500,
        reward = 25000,
    },
    {
        id = "KILLS_1000",
        icon = "Interface\\Icons\\Ability_Warrior_SavageBlow",
        category = "Combat",
        name = "Slayer 1000",
        description = "Defeat 1000 creatures.",
        type = "stat",
        stat = "kills",
        target = 1000,
        reward = 50000,
    },
    {
        id = "KILLS_2500",
        icon = "Interface\\Icons\\Ability_Rogue_Ambush",
        category = "Combat",
        name = "Slayer 2500",
        description = "Defeat 2500 creatures.",
        type = "stat",
        stat = "kills",
        target = 2500,
        reward = 100000,
    },
    {
        id = "KILLS_5000",
        icon = "Interface\\Icons\\Ability_Warrior_Cleave",
        category = "Combat",
        name = "Slayer 5000",
        description = "Defeat 5000 creatures.",
        type = "stat",
        stat = "kills",
        target = 5000,
        reward = 200000,
    },
    {
        id = "NORMALKILLS_100",
        icon = "Interface\\Icons\\Ability_Warrior_DecisiveStrike",
        category = "Combat",
        name = "Ordinary Foe 100",
        description = "Defeat 100 ordinary foe targets.",
        type = "stat",
        stat = "normalKills",
        target = 100,
        reward = 10000,
    },
    {
        id = "NORMALKILLS_500",
        icon = "Interface\\Icons\\Ability_Warrior_Charge",
        category = "Combat",
        name = "Ordinary Foe 500",
        description = "Defeat 500 ordinary foe targets.",
        type = "stat",
        stat = "normalKills",
        target = 500,
        reward = 25000,
    },
    {
        id = "NORMALKILLS_1000",
        icon = "Interface\\Icons\\Ability_Warrior_WeaponMastery",
        category = "Combat",
        name = "Ordinary Foe 1000",
        description = "Defeat 1000 ordinary foe targets.",
        type = "stat",
        stat = "normalKills",
        target = 1000,
        reward = 50000,
    },
    {
        id = "ELITEKILLS_25",
        icon = "Interface\\Icons\\Achievement_Boss_Archimonde",
        category = "Combat",
        name = "Elite Hunter 25",
        description = "Defeat 25 elite hunter targets.",
        type = "stat",
        stat = "eliteKills",
        target = 25,
        reward = 15000,
    },
    {
        id = "ELITEKILLS_100",
        icon = "Interface\\Icons\\Ability_Warrior_ShieldWall",
        category = "Combat",
        name = "Elite Hunter 100",
        description = "Defeat 100 elite hunter targets.",
        type = "stat",
        stat = "eliteKills",
        target = 100,
        reward = 40000,
    },
    {
        id = "ELITEKILLS_250",
        icon = "Interface\\Icons\\Ability_Warrior_Devastate",
        category = "Combat",
        name = "Elite Hunter 250",
        description = "Defeat 250 elite hunter targets.",
        type = "stat",
        stat = "eliteKills",
        target = 250,
        reward = 90000,
    },
    {
        id = "RAREKILLS_10",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_15",
        category = "Combat",
        name = "Rare Hunter 10",
        description = "Defeat 10 rare hunter targets.",
        type = "stat",
        stat = "rareKills",
        target = 10,
        reward = 20000,
    },
    {
        id = "RAREKILLS_50",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_17",
        category = "Combat",
        name = "Rare Hunter 50",
        description = "Defeat 50 rare hunter targets.",
        type = "stat",
        stat = "rareKills",
        target = 50,
        reward = 60000,
    },
    {
        id = "RAREKILLS_100",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_13",
        category = "Combat",
        name = "Rare Hunter 100",
        description = "Defeat 100 rare hunter targets.",
        type = "stat",
        stat = "rareKills",
        target = 100,
        reward = 125000,
    },
    {
        id = "RAREELITEKILLS_5",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_18",
        category = "Combat",
        name = "Rare Elite Hunter 5",
        description = "Defeat 5 rare elite hunter targets.",
        type = "stat",
        stat = "rareEliteKills",
        target = 5,
        reward = 25000,
    },
    {
        id = "RAREELITEKILLS_25",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_16",
        category = "Combat",
        name = "Rare Elite Hunter 25",
        description = "Defeat 25 rare elite hunter targets.",
        type = "stat",
        stat = "rareEliteKills",
        target = 25,
        reward = 75000,
    },
    {
        id = "RAREELITEKILLS_50",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_14",
        category = "Combat",
        name = "Rare Elite Hunter 50",
        description = "Defeat 50 rare elite hunter targets.",
        type = "stat",
        stat = "rareEliteKills",
        target = 50,
        reward = 150000,
    },
    {
        id = "WORLDBOSSKILLS_1",
        icon = "Interface\\Icons\\Achievement_Boss_Ragnaros",
        category = "Combat",
        name = "Boss Slayer 1",
        description = "Defeat 1 boss slayer targets.",
        type = "stat",
        stat = "worldBossKills",
        target = 1,
        reward = 15000,
    },
    {
        id = "WORLDBOSSKILLS_10",
        icon = "Interface\\Icons\\Achievement_Boss_Onyxia",
        category = "Combat",
        name = "Boss Slayer 10",
        description = "Defeat 10 boss slayer targets.",
        type = "stat",
        stat = "worldBossKills",
        target = 10,
        reward = 50000,
    },
    {
        id = "WORLDBOSSKILLS_25",
        icon = "Interface\\Icons\\Achievement_Boss_Nefarian",
        category = "Combat",
        name = "Boss Slayer 25",
        description = "Defeat 25 boss slayer targets.",
        type = "stat",
        stat = "worldBossKills",
        target = 25,
        reward = 125000,
    },
    {
        id = "WORLDBOSSKILLS_50",
        icon = "Interface\\Icons\\Achievement_Boss_KelThuzad",
        category = "Combat",
        name = "Boss Slayer 50",
        description = "Defeat 50 boss slayer targets.",
        type = "stat",
        stat = "worldBossKills",
        target = 50,
        reward = 250000,
    },
    {
        id = "ZONES_5",
        icon = "Interface\\Icons\\Achievement_ExploreEasternKingdoms",
        category = "Exploration",
        name = "Wanderer 5",
        description = "Visit 5 different zones.",
        type = "stat",
        stat = "visitedZones",
        target = 5,
        reward = 10000,
    },
    {
        id = "ZONES_10",
        icon = "Interface\\Icons\\Achievement_ExploreKalimdor",
        category = "Exploration",
        name = "Wanderer 10",
        description = "Visit 10 different zones.",
        type = "stat",
        stat = "visitedZones",
        target = 10,
        reward = 20000,
    },
    {
        id = "ZONES_25",
        -- Use the same verified classic map texture as Wanderer 50; the compass
        -- texture is missing in the Forever client and appeared as a blank icon.
        icon = "Interface\\Icons\\INV_Misc_Map_01",
        category = "Exploration",
        name = "Wanderer 25",
        description = "Visit 25 different zones.",
        type = "stat",
        stat = "visitedZones",
        target = 25,
        reward = 50000,
    },
    {
        id = "ZONES_50",
        icon = "Interface\\Icons\\INV_Misc_Map_01",
        category = "Exploration",
        name = "Wanderer 50",
        description = "Visit 50 different zones.",
        type = "stat",
        stat = "visitedZones",
        target = 50,
        reward = 100000,
    },
    {
        id = "ZONES_100",
        icon = "Interface\\Icons\\Achievement_Explorer",
        category = "Exploration",
        name = "Wanderer 100",
        description = "Visit 100 different zones.",
        type = "stat",
        stat = "visitedZones",
        target = 100,
        reward = 200000,
    },
    {
        id = "LEGACY_1",
        icon = "Interface\\Icons\\Achievement_General",
        category = "Legacy",
        name = "Legacy 1",
        description = "Have 1 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 1,
        reward = 10000,
    },
    {
        id = "LEGACY_10",
        icon = "Interface\\Icons\\Achievement_Arena_2v2_7",
        category = "Legacy",
        name = "Legacy 10",
        description = "Have 10 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 10,
        reward = 25000,
    },
    {
        id = "LEGACY_25",
        icon = "Interface\\Icons\\Achievement_Arena_3v3_7",
        category = "Legacy",
        name = "Legacy 25",
        description = "Have 25 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 25,
        reward = 50000,
    },
    {
        id = "LEGACY_50",
        icon = "Interface\\Icons\\Achievement_PVP_A_16",
        category = "Legacy",
        name = "Legacy 50",
        description = "Have 50 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 50,
        reward = 100000,
    },
    {
        id = "LEGACY_100",
        icon = "Interface\\Icons\\Achievement_PVP_H_16",
        category = "Legacy",
        name = "Legacy 100",
        description = "Have 100 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 100,
        reward = 200000,
    },
    {
        id = "LEGACY_250",
        icon = "Interface\\Icons\\Achievement_Leader",
        category = "Legacy",
        name = "Legacy 250",
        description = "Have 250 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 250,
        reward = 400000,
    },
    {
        id = "LEGACY_500",
        icon = "Interface\\Icons\\Achievement_Gladiator_01",
        category = "Legacy",
        name = "Legacy 500",
        description = "Have 500 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 500,
        reward = 750000,
    },
    {
        id = "LEGACY_DUNGEONS_1",
        icon = "Interface\\Icons\\Achievement_Dungeon",
        category = "Dungeons & Raids",
        name = "First Spelunker Step",
        description = "Complete your first native Legacy dungeon challenge objective.",
        type = "accountStat",
        stat = "legacyDungeonCriteriaCount",
        target = 1,
        reward = 10000,
    },
    {
        id = "LEGACY_DUNGEONS_5",
        icon = "Interface\\Icons\\Achievement_Dungeon_ClassicDungeonMaster",
        category = "Dungeons & Raids",
        name = "Dungeon Delver",
        description = "Complete 5 native Legacy dungeon challenge objectives.",
        type = "accountStat",
        stat = "legacyDungeonCriteriaCount",
        target = 5,
        reward = 25000,
    },
    {
        id = "LEGACY_DUNGEONS_10",
        icon = "Interface\\Icons\\Achievement_Dungeon_ClassicRaider",
        category = "Dungeons & Raids",
        name = "Seasoned Delver",
        description = "Complete 10 native Legacy dungeon challenge objectives.",
        type = "accountStat",
        stat = "legacyDungeonCriteriaCount",
        target = 10,
        reward = 50000,
    },
    {
        id = "LEGACY_DUNGEONS_20",
        icon = "Interface\\Icons\\Achievement_Dungeon_OutlandDungeonMaster",
        category = "Dungeons & Raids",
        name = "Veteran Delver",
        description = "Complete 20 native Legacy dungeon challenge objectives.",
        type = "accountStat",
        stat = "legacyDungeonCriteriaCount",
        target = 20,
        reward = 100000,
    },
    {
        id = "LEGACY_DUNGEONS_30",
        icon = "Interface\\Icons\\Achievement_Dungeon_NorthrendDungeonMaster",
        category = "Dungeons & Raids",
        name = "Master Delver",
        description = "Complete 30 native Legacy dungeon challenge objectives.",
        type = "accountStat",
        stat = "legacyDungeonCriteriaCount",
        target = 30,
        reward = 200000,
    },
    {
        id = "LEGACY_1000",
        icon = "Interface\\Icons\\Achievement_GuildPerk_EverybodysFriend",
        category = "Legacy",
        name = "Legacy 1000",
        description = "Have 1000 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 1000,
        reward = 1250000,
    },
}

-- =========================================================
-- PROFILE INITIALIZATION / DATA MIGRATION
-- =========================================================

local function InitializeProfile(profile)
    profile.prestigeLevel = profile.prestigeLevel or 0
    profile.currentXP = profile.currentXP or 0
    profile.completedQuests = profile.completedQuests or 0
    profile.completedQuestIDs = profile.completedQuestIDs or {}
    profile.history = profile.history or {}
    profile.achievements = profile.achievements or {}

    -- One-time migration to the x100 XP scale. Keep existing progress intact.
    if (tonumber(profile.xpScaleVersion) or 0) < 2 then
        profile.currentXP = (tonumber(profile.currentXP) or 0) * 100
        for _, entry in ipairs(profile.history) do
            if type(entry) == "table" and tonumber(entry.amount) then
                entry.amount = tonumber(entry.amount) * 100
            end
        end
        profile.xpScaleVersion = 2
    end

    profile.stats = profile.stats or {}
    profile.stats.dungeons = profile.stats.dungeons or 0
    profile.stats.raidBosses = profile.stats.raidBosses or 0
    profile.stats.gathering = profile.stats.gathering or 0
    profile.stats.crafting = profile.stats.crafting or 0

    -- Kill statistics
    profile.stats.kills = profile.stats.kills or 0
    profile.stats.normalKills = profile.stats.normalKills or 0
    profile.stats.eliteKills = profile.stats.eliteKills or 0
    profile.stats.rareKills = profile.stats.rareKills or 0
    profile.stats.rareEliteKills = profile.stats.rareEliteKills or 0
    profile.stats.worldBossKills = profile.stats.worldBossKills or 0
    profile.stats.visitedZones = profile.stats.visitedZones or 0
    profile.visitedZoneIDs = profile.visitedZoneIDs or {}

    -- Recent GUIDs prevent duplicate kill events.
    profile.recentKillGUIDs = profile.recentKillGUIDs or {}
    profile.recentKillOrder = profile.recentKillOrder or {}

    -- Test profile support
    profile.testQuestCounter = profile.testQuestCounter or 0

    profile.settings = profile.settings or {}
    profile.settings.showAchievementToast = profile.settings.showAchievementToast ~= false
    profile.settings.showFloatingXP = profile.settings.showFloatingXP ~= false
    profile.settings.playAchievementSound = profile.settings.playAchievementSound ~= false
    profile.settings.achievementSound = profile.settings.achievementSound or "ACHIEVEMENT"
    profile.settings.achievementSoundVolume = math.max(0, math.min(1, tonumber(profile.settings.achievementSoundVolume) or 0.8))
    profile.settings.toastPosition = profile.settings.toastPosition or "TOP"
    profile.settings.toastX = tonumber(profile.settings.toastX)
    profile.settings.toastY = tonumber(profile.settings.toastY)
    profile.settings.toastScale = tonumber(profile.settings.toastScale) or 1

    profile.settings.xpX = tonumber(profile.settings.xpX)
    profile.settings.xpY = tonumber(profile.settings.xpY)
    profile.settings.xpFont = tonumber(profile.settings.xpFont) or 1
    profile.settings.xpColor = tonumber(profile.settings.xpColor) or 1
    profile.settings.xpDirection = profile.settings.xpDirection == "DOWN" and "DOWN" or "UP"
    profile.settings.xpStackMode = profile.settings.xpStackMode == "STACK" and "STACK" or "OVERLAP"
    profile.settings.xpDuration = math.max(1, math.min(10, tonumber(profile.settings.xpDuration) or 3))

    -- Persistent HUD widgets: XP progress bar and current Prestige level.
    profile.settings.showPrestigeXPBar = profile.settings.showPrestigeXPBar ~= false
    profile.settings.showPrestigeLevelHUD = profile.settings.showPrestigeLevelHUD ~= false
    profile.settings.prestigeLevelAttachToPlayerFrame = profile.settings.prestigeLevelAttachToPlayerFrame ~= false
    profile.settings.prestigeBarX = tonumber(profile.settings.prestigeBarX)
    profile.settings.prestigeBarY = tonumber(profile.settings.prestigeBarY)
    profile.settings.prestigeLevelX = tonumber(profile.settings.prestigeLevelX)
    profile.settings.prestigeLevelY = tonumber(profile.settings.prestigeLevelY)
    profile.settings.prestigeBarWidth = math.max(220, math.min(600, tonumber(profile.settings.prestigeBarWidth) or 320))
    profile.settings.prestigeBarHeight = math.max(18, math.min(36, tonumber(profile.settings.prestigeBarHeight) or 18))
    profile.settings.prestigeBarScale = math.max(0.65, math.min(1.8, tonumber(profile.settings.prestigeBarScale) or 1))
    profile.settings.prestigeLevelScale = math.max(0.65, math.min(1.8, tonumber(profile.settings.prestigeLevelScale) or 1))
    profile.settings.prestigeBarFont = math.max(1, tonumber(profile.settings.prestigeBarFont) or 1)
    profile.settings.prestigeLevelFont = math.max(1, tonumber(profile.settings.prestigeLevelFont) or 1)
    profile.settings.prestigeBarColor = math.max(1, tonumber(profile.settings.prestigeBarColor) or 2)
    profile.settings.prestigeTextColor = math.max(1, tonumber(profile.settings.prestigeTextColor) or 2)
end

local function InitializeDatabase()
    InitializeProfile(ForeverPrestigeDB)

    ForeverPrestigeAccountDB = ForeverPrestigeAccountDB or {}
    ForeverPrestigeAccountDB.legacyAchievementIDs = ForeverPrestigeAccountDB.legacyAchievementIDs or {}
    ForeverPrestigeAccountDB.legacyAchievementMeta = ForeverPrestigeAccountDB.legacyAchievementMeta or {}
    ForeverPrestigeAccountDB.achievementClaims = ForeverPrestigeAccountDB.achievementClaims or {}
    ForeverPrestigeAccountDB.legacyDungeonCriteria = ForeverPrestigeAccountDB.legacyDungeonCriteria or {}
    ForeverPrestigeAccountDB.legacyDungeonCriteriaCount = tonumber(ForeverPrestigeAccountDB.legacyDungeonCriteriaCount) or 0
    ForeverPrestigeAccountDB.legacyAchievements = tonumber(ForeverPrestigeAccountDB.legacyAchievements) or 0

    ForeverPrestigeDB.test = ForeverPrestigeDB.test or {}
    InitializeProfile(ForeverPrestigeDB.test)
end

-- =========================================================
-- PRESTIGE XP
-- =========================================================

local function GetRequiredXP(level)
    level = math.max(1, tonumber(level) or 1)
    local baseLevel = math.min(level, 60)
    local extraLevels = math.max(0, level - 60)

    -- x100 economy: 100x the former curve through Prestige 60.
    -- Beyond 60, requirements continue growing exponentially by 8% per level.
    local baseXP = 100000 * (1.20 ^ baseLevel)
    local scaling = 1.08 ^ extraLevels

    return math.floor(baseXP * scaling * 0.5)
end

local function AddHistory(profile, amount, source, targetName)
    table.insert(profile.history, 1, {
        amount = amount,
        source = source,
        targetName = targetName,
        time = date("%Y-%m-%d %H:%M:%S"),
    })

    while #profile.history > 10 do
        table.remove(profile.history)
    end
end

local CheckAchievements
local RefreshPrestigeUI
local FormatNumber

-- Lightweight, native WoW-style reward notifications.
local function GetNotificationSettings()
    InitializeProfile(ForeverPrestigeDB)
    return ForeverPrestigeDB.settings
end

local ACHIEVEMENT_SOUND_OPTIONS = {}

local function BuildAchievementSoundOptions()
    -- A small, curated list instead of every internal SOUNDKIT constant.
    local preferred = {
        { key = "ACHIEVEMENT", label = "Achievement unlocked" },
        { key = "LEVELUP", label = "Level up" },
        { key = "QUEST_COMPLETE", label = "Quest complete" },
        { key = "RAID_WARNING", label = "Raid warning" },
        { key = "READY_CHECK", label = "Ready check" },
        { key = "IG_MAINMENU_OPTION", label = "Menu click" },
    }
    local options = {}
    if type(SOUNDKIT) == "table" then
        for _, item in ipairs(preferred) do
            local soundKitID = SOUNDKIT[item.key]
            if type(soundKitID) == "number" then
                options[#options + 1] = {
                    key = item.key,
                    label = item.label,
                    soundKitID = soundKitID,
                }
            end
        end
    end
    ACHIEVEMENT_SOUND_OPTIONS = options
    return options
end

local function GetAchievementSoundOption(settings)
    settings = settings or GetNotificationSettings()
    local selected = settings.achievementSound or "ACHIEVEMENT"
    for _, option in ipairs(ACHIEVEMENT_SOUND_OPTIONS) do
        if option.key == selected then return option end
    end
    return ACHIEVEMENT_SOUND_OPTIONS[1]
end

local function GetAchievementSoundKit(settings)
    local option = GetAchievementSoundOption(settings)
    return option and option.soundKitID or nil
end

local function PlayAchievementSound(preview)
    local settings = GetNotificationSettings()
    if not preview and not settings.playAchievementSound then return end

    local soundKitID = GetAchievementSoundKit(settings)
    if not soundKitID then
        Print("No SoundKit selected or SOUNDKIT is unavailable in this client.")
        return
    end

    -- Prefer the legacy numeric PlaySound API used by classic clients.
    if type(PlaySound) == "function" then
        local ok = pcall(PlaySound, soundKitID)
        if ok then return end
    end
    if C_Sound and type(C_Sound.PlaySound) == "function" then
        local ok = pcall(C_Sound.PlaySound, soundKitID)
        if ok then return end
    end
    Print("Sound playback failed. Check the WoW sound settings and selected sound.")
end

local XP_FLOATING_FRAMES = {}
local function DiscoverXPFonts()
    local found, seen = {}, {}
    if GetFonts and GetFontInfo then
        local ok, names = pcall(GetFonts)
        if ok and type(names) == "table" then
            for _, fontName in ipairs(names) do
                local infoOK, path = pcall(GetFontInfo, fontName)
                if infoOK and type(path) == "string" and path ~= "" then
                    local key = string.lower(path)
                    if not seen[key] then
                        seen[key] = true
                        table.insert(found, { name = tostring(fontName), path = path })
                    end
                end
            end
        end
    end
    local fallback = {
        { name = "Friz Quadrata", path = "Fonts\\FRIZQT__.TTF" },
        { name = "Arial Narrow", path = "Fonts\\ARIALN.TTF" },
        { name = "Morpheus", path = "Fonts\\MORPHEUS.TTF" },
        { name = "Skurri", path = "Fonts\\SKURRI.TTF" },
    }
    for _, font in ipairs(fallback) do
        local key = string.lower(font.path)
        if not seen[key] then
            seen[key] = true
            table.insert(found, font)
        end
    end
    table.sort(found, function(a, b) return string.lower(a.name) < string.lower(b.name) end)
    return found
end

local XP_FONTS = DiscoverXPFonts()
local XP_COLORS = {
    { name = "Epic Purple", hex = "ffa335ee", r = 0.639, g = 0.208, b = 0.933 },
    { name = "Gold", hex = "ffffd34e", r = 1, g = 0.827, b = 0.306 },
    { name = "Cyan", hex = "ff00e5ff", r = 0, g = 0.898, b = 1 },
    { name = "White", hex = "ffffffff", r = 1, g = 1, b = 1 },
    { name = "Green", hex = "ff1eff00", r = 0.118, g = 1, b = 0 },
}

local function GetXPColor(settings)
    local r = tonumber(settings.xpColorR)
    local g = tonumber(settings.xpColorG)
    local b = tonumber(settings.xpColorB)
    if r == nil or g == nil or b == nil then
        local preset = XP_COLORS[tonumber(settings.xpColor) or 1] or XP_COLORS[1]
        r, g, b = preset.r, preset.g, preset.b
    end
    local function byte(value) return math.max(0, math.min(255, math.floor(value * 255 + 0.5))) end
    return {
        r = r, g = g, b = b,
        hex = string.format("ff%02x%02x%02x", byte(r), byte(g), byte(b)),
        name = "Custom",
    }
end

local function GetXPAnchor(settings)
    local x = settings.xpX
    local y = settings.xpY
    if x == nil or y == nil then return 0, 0 end
    return x, y
end

local function ShowFloatingPrestigeXP(amount, creatureName)
    if not UIParent or not CreateFrame then return end
    local settings = GetNotificationSettings()
    if not settings.showFloatingXP then return end

    local active = {}
    local usedSlots = {}
    for _, item in ipairs(XP_FLOATING_FRAMES) do
        if item and item:IsShown() then
            table.insert(active, item)
            if item.xpStackIndex ~= nil then
                usedSlots[item.xpStackIndex] = true
            end
        end
    end
    XP_FLOATING_FRAMES = active

    -- OVERLAP preserves the original compact animation. STACK assigns
    -- a free vertical lane to every visible notification.
    local stackMode = settings.xpStackMode or "OVERLAP"
    local stackIndex = #active
    if stackMode == "STACK" then
        stackIndex = 0
        while usedSlots[stackIndex] do
            stackIndex = stackIndex + 1
        end
    end
    local stackSpacing = stackMode == "STACK" and 60 or 34
    local scrollDistance = stackMode == "STACK" and 90 or 72
    local direction = settings.xpDirection or "UP"
    local sign = direction == "DOWN" and -1 or 1
    local duration = math.max(1, math.min(10, settings.xpDuration or 3))
    local color = GetXPColor(settings)
    local font = XP_FONTS[settings.xpFont] or XP_FONTS[1]
    local x, y = GetXPAnchor(settings)

    local frame = CreateFrame("Frame", nil, UIParent)
    frame:SetFrameStrata("HIGH")
    frame:SetSize(340, stackMode == "STACK" and 56 or 52)
    frame.xpStackIndex = stackIndex
    frame:SetPoint("CENTER", UIParent, "CENTER", x, y + sign * stackIndex * stackSpacing)
    frame:SetAlpha(1)

    local xpText = frame:CreateFontString(nil, "OVERLAY")
    xpText:SetPoint("CENTER", frame, "CENTER", 0, 7)
    xpText:SetFont(font.path, 25, "OUTLINE")
    xpText:SetText("|c" .. color.hex .. "+" .. tostring(amount) .. " XP|r")
    if xpText.SetShadowOffset then xpText:SetShadowOffset(1, -1) end

    if creatureName and creatureName ~= "" then
        local mobText = frame:CreateFontString(nil, "OVERLAY")
        mobText:SetPoint("TOP", xpText, "BOTTOM", 0, -1)
        mobText:SetFont(font.path, 12, "OUTLINE")
        mobText:SetText("|cffd8c5ed" .. tostring(creatureName) .. "|r")
    end

    local elapsed = 0
    table.insert(XP_FLOATING_FRAMES, frame)
    frame:SetScript("OnUpdate", function(self, delta)
        elapsed = elapsed + delta
        local progress = math.min(elapsed / duration, 1)
        self:ClearAllPoints()
        self:SetPoint("CENTER", UIParent, "CENTER",
            x, y + sign * (stackIndex * stackSpacing + progress * scrollDistance))
        local fadeStart = math.max(0, duration - 0.65)
        if elapsed > fadeStart then
            self:SetAlpha(math.max(0, 1 - (elapsed - fadeStart) / math.max(0.01, duration - fadeStart)))
        end
        if elapsed >= duration then
            self:SetScript("OnUpdate", nil)
            self:Hide()
        end
    end)
end

local function ShowAchievementCelebration(achievement)
    if not UIParent or not CreateFrame or not achievement then return end
    local settings = GetNotificationSettings()
    if not settings.showAchievementToast then return end

    local frame = CreateFrame("Frame", nil, UIParent)
    frame:SetFrameStrata("DIALOG")
    frame:SetSize(360, 92)
    frame:SetScale(math.max(0.75, math.min(1.5, settings.toastScale or 1)))
    if settings.toastX ~= nil and settings.toastY ~= nil then
        frame:SetPoint("CENTER", UIParent, "CENTER", settings.toastX, settings.toastY)
    else
        local position = settings.toastPosition or "TOP"
        if position == "CENTER" then
            frame:SetPoint("CENTER", UIParent, "CENTER", 0, 80)
        elseif position == "BOTTOM" then
            frame:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 170)
        else
            frame:SetPoint("TOP", UIParent, "TOP", 0, -150)
        end
    end

    local bg = frame:CreateTexture(nil, "BACKGROUND")
    bg:SetTexture("Interface\\Buttons\\WHITE8X8")
    bg:SetVertexColor(0.025, 0.022, 0.018, 0.96)
    bg:SetAllPoints(frame)

    local border = frame:CreateTexture(nil, "BORDER")
    border:SetTexture("Interface\\Buttons\\WHITE8X8")
    border:SetVertexColor(0.78, 0.58, 0.24, 1)
    border:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    border:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    border:SetHeight(2)

    local icon = frame:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(achievement.icon or "Interface\\Icons\\INV_Misc_Note_01")
    icon:SetSize(58, 58)
    icon:SetPoint("LEFT", frame, "LEFT", 16, -2)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local heading = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    heading:SetPoint("TOPLEFT", icon, "TOPRIGHT", 14, -4)
    heading:SetText("|cffffd34eACHIEVEMENT UNLOCKED!|r")

    local name = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    name:SetPoint("TOPLEFT", heading, "BOTTOMLEFT", 0, -8)
    name:SetWidth(255)
    name:SetJustifyH("LEFT")
    name:SetText(achievement.name)

    local sub = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sub:SetPoint("BOTTOMLEFT", name, "BOTTOMLEFT", 0, -18)
    sub:SetText("|cffc9b58aForeverPrestige|r")

    local elapsed = 0
    frame:SetAlpha(0)
    frame:SetScript("OnUpdate", function(self, delta)
        elapsed = elapsed + delta
        local alpha = 1
        if elapsed < 0.25 then
            alpha = elapsed / 0.25
        elseif elapsed > 3.4 then
            alpha = math.max(0, 1 - (elapsed - 3.4) / 0.7)
        end
        self:SetAlpha(alpha)
        if elapsed >= 4.1 then self:SetScript("OnUpdate", nil); self:Hide() end
    end)
end

local function ShowPrestigeLevelUp(level)
    if not UIParent or not CreateFrame then return end

    -- A compact, animated celebration toast: gold crest, sweeping highlight,
    -- soft pulse, and a spring-like entrance/exit.
    local frame = CreateFrame("Frame", nil, UIParent)
    frame:SetFrameStrata("DIALOG")
    frame:SetFrameLevel(80)
    frame:SetSize(460, 142)
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, 125)
    frame:SetScale(0.72)
    frame:SetAlpha(0)

    local shadow = frame:CreateTexture(nil, "BACKGROUND")
    shadow:SetTexture("Interface\\Buttons\\WHITE8X8")
    shadow:SetVertexColor(0, 0, 0, 0.72)
    shadow:SetPoint("TOPLEFT", frame, "TOPLEFT", -5, 5)
    shadow:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 5, -5)

    local bg = frame:CreateTexture(nil, "BORDER")
    bg:SetTexture("Interface\\Buttons\\WHITE8X8")
    bg:SetVertexColor(0.025, 0.021, 0.012, 0.97)
    bg:SetAllPoints(frame)

    local inner = frame:CreateTexture(nil, "ARTWORK")
    inner:SetTexture("Interface\\Buttons\\WHITE8X8")
    inner:SetVertexColor(0.12, 0.085, 0.025, 0.22)
    inner:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, -2)
    inner:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)

    local borderTop = frame:CreateTexture(nil, "OVERLAY")
    borderTop:SetTexture("Interface\\Buttons\\WHITE8X8")
    borderTop:SetVertexColor(1, 0.72, 0.22, 1)
    borderTop:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    borderTop:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    borderTop:SetHeight(3)

    local borderBottom = frame:CreateTexture(nil, "OVERLAY")
    borderBottom:SetTexture("Interface\\Buttons\\WHITE8X8")
    borderBottom:SetVertexColor(0.72, 0.43, 0.10, 0.9)
    borderBottom:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 0)
    borderBottom:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
    borderBottom:SetHeight(2)

    local crestGlow = frame:CreateTexture(nil, "ARTWORK")
    crestGlow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    crestGlow:SetBlendMode("ADD")
    crestGlow:SetVertexColor(1, 0.68, 0.16, 0.75)
    crestGlow:SetSize(104, 104)
    crestGlow:SetPoint("LEFT", frame, "LEFT", 8, 0)

    local crest = frame:CreateTexture(nil, "OVERLAY")
    crest:SetTexture("Interface\\Icons\\Achievement_Level_80")
    crest:SetSize(62, 62)
    crest:SetPoint("LEFT", frame, "LEFT", 29, 0)
    crest:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local heading = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    heading:SetPoint("TOPLEFT", frame, "TOPLEFT", 116, -25)
    heading:SetText("|cffffd34ePRESTIGE LEVEL UP!|r")

    local value = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    value:SetPoint("TOPLEFT", heading, "BOTTOMLEFT", 0, -7)
    value:SetText("|cffffffffPRESTIGE " .. tostring(level) .. "|r")

    local subtitle = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subtitle:SetPoint("TOPLEFT", value, "BOTTOMLEFT", 1, -5)
    subtitle:SetText("|cffc9a96eYOUR LEGEND GROWS STRONGER|r")

    local shine = frame:CreateTexture(nil, "OVERLAY")
    shine:SetTexture("Interface\\Buttons\\WHITE8X8")
    shine:SetBlendMode("ADD")
    shine:SetVertexColor(1, 0.88, 0.55, 0.18)
    shine:SetWidth(58)
    shine:SetPoint("TOP", frame, "TOP", -250, -3)
    shine:SetPoint("BOTTOM", frame, "BOTTOM", -250, 3)

    local elapsed = 0
    frame:SetScript("OnUpdate", function(self, delta)
        elapsed = elapsed + delta

        local alpha = 1
        local scale = 1
        if elapsed < 0.38 then
            local t = elapsed / 0.38
            local eased = 1 - (1 - t) * (1 - t) * (1 - t)
            alpha = t
            scale = 0.72 + 0.36 * eased
        elseif elapsed < 0.62 then
            local t = (elapsed - 0.38) / 0.24
            scale = 1.08 - 0.08 * t
        elseif elapsed < 4.25 then
            local pulse = (math.sin((elapsed - 0.62) * 3.2) + 1) * 0.5
            crestGlow:SetAlpha(0.48 + pulse * 0.38)
            borderTop:SetAlpha(0.78 + pulse * 0.22)
            local sweep = (elapsed - 0.62) / 0.85
            if sweep <= 1 then
                shine:ClearAllPoints()
                shine:SetPoint("TOP", frame, "TOP", -250 + 500 * sweep, -3)
                shine:SetPoint("BOTTOM", frame, "BOTTOM", -250 + 500 * sweep, 3)
            else
                shine:SetAlpha(0)
            end
        else
            local t = math.min(1, (elapsed - 4.25) / 0.48)
            alpha = 1 - t
            scale = 1 - 0.08 * t
        end

        self:SetAlpha(alpha)
        self:SetScale(scale)
        if elapsed >= 4.73 then
            self:SetScript("OnUpdate", nil)
            self:Hide()
        end
    end)
end

local PRESTIGE_HUD = {}

local function GetPrestigeHUDColor(index)
    return XP_COLORS[tonumber(index) or 2] or XP_COLORS[2]
end

-- Prestige frame tiers follow the actual Prestige achievement milestones.
-- Each tier changes the frame color and its title without relying on external icon files.
local PRESTIGE_HUD_TIERS = {
    { level = 0, name = "UNRANKED", r = 0.48, g = 0.43, b = 0.35 },
    { level = 1, name = "INITIATE", r = 0.72, g = 0.43, b = 0.22 },
    { level = 10, name = "RISING STAR", r = 0.68, g = 0.77, b = 0.88 },
    { level = 50, name = "VETERAN", r = 1.00, g = 0.72, b = 0.25 },
    { level = 100, name = "CHAMPION", r = 0.24, g = 0.82, b = 0.55 },
    { level = 500, name = "MASTER", r = 0.30, g = 0.58, b = 1.00 },
    { level = 1000, name = "LEGEND", r = 0.72, g = 0.43, b = 1.00 },
    { level = 2500, name = "ETERNAL", r = 1.00, g = 0.30, b = 0.38 },
    { level = 5000, name = "ASCENDANT", r = 1.00, g = 0.86, b = 0.48 },
}

local function GetPrestigeHUDTier(prestigeLevel)
    local currentTier = PRESTIGE_HUD_TIERS[1]
    local level = tonumber(prestigeLevel) or 0
    for _, tier in ipairs(PRESTIGE_HUD_TIERS) do
        if level >= tier.level then
            currentTier = tier
        else
            break
        end
    end
    return currentTier
end

local function ApplyPrestigeHUDFrame(levelFrame, prestigeLevel)
    if not levelFrame or not levelFrame.frameParts or not levelFrame.tier then return end
    local tier = GetPrestigeHUDTier(prestigeLevel)
    for _, part in ipairs(levelFrame.frameParts) do
        part:SetVertexColor(tier.r, tier.g, tier.b, 1)
    end
    levelFrame.tier:SetText(tier.name)
    levelFrame.tier:SetTextColor(tier.r, tier.g, tier.b, 1)
end

local function ApplyPrestigeHUDFont(fontString, fontIndex, size)
    local font = XP_FONTS[tonumber(fontIndex) or 1] or XP_FONTS[1]
    fontString:SetFont(font.path, size, "OUTLINE")
end

local function UpdatePrestigeHUD()
    if not PRESTIGE_HUD.bar or not PRESTIGE_HUD.level then return end
    local settings = GetNotificationSettings()
    local level = tonumber(ForeverPrestigeDB.prestigeLevel) or 0
    local current = tonumber(ForeverPrestigeDB.currentXP) or 0
    local required = math.max(1, GetRequiredXP(level + 1))
    local progress = math.min(current / required, 1)

    PRESTIGE_HUD.bar:SetMinMaxValues(0, required)
    PRESTIGE_HUD.bar:SetValue(math.min(current, required))
    PRESTIGE_HUD.bar.value:SetText(FormatNumber(current) .. " / " .. FormatNumber(required) .. " XP")
    PRESTIGE_HUD.bar.percent:SetText(math.floor(progress * 100) .. "%")
    PRESTIGE_HUD.bar.value:SetTextColor(0.96, 0.91, 0.78)
    PRESTIGE_HUD.bar.percent:SetTextColor(1, 0.82, 0.42)
    PRESTIGE_HUD.bar:SetStatusBarColor(
        GetPrestigeHUDColor(settings.prestigeBarColor).r,
        GetPrestigeHUDColor(settings.prestigeBarColor).g,
        GetPrestigeHUDColor(settings.prestigeBarColor).b,
        1
    )
    ApplyPrestigeHUDFont(PRESTIGE_HUD.bar.value, settings.prestigeBarFont, 11)
    ApplyPrestigeHUDFont(PRESTIGE_HUD.bar.percent, settings.prestigeBarFont, 11)

    PRESTIGE_HUD.level.number:SetText(FormatNumber(level))
    local levelColor = GetPrestigeHUDColor(settings.prestigeTextColor)
    PRESTIGE_HUD.level.number:SetTextColor(levelColor.r, levelColor.g, levelColor.b)
    ApplyPrestigeHUDFont(PRESTIGE_HUD.level.number, settings.prestigeLevelFont, 25)
    ApplyPrestigeHUDFont(PRESTIGE_HUD.level.label, settings.prestigeLevelFont, 8)
    ApplyPrestigeHUDFont(PRESTIGE_HUD.level.tier, settings.prestigeLevelFont, 7)
    ApplyPrestigeHUDFrame(PRESTIGE_HUD.level, level)

    PRESTIGE_HUD.bar:SetSize(settings.prestigeBarWidth or 320, settings.prestigeBarHeight or 18)
    PRESTIGE_HUD.bar:SetScale(settings.prestigeBarScale or 1)
    PRESTIGE_HUD.level:SetScale(settings.prestigeLevelScale or 1)
    if settings.showPrestigeXPBar then PRESTIGE_HUD.bar:Show() else PRESTIGE_HUD.bar:Hide() end
    if settings.showPrestigeLevelHUD then PRESTIGE_HUD.level:Show() else PRESTIGE_HUD.level:Hide() end
end

local function CreatePrestigeHUD()
    if not UIParent or not CreateFrame then return end
    local settings = GetNotificationSettings()

    if not PRESTIGE_HUD.bar then
        local bar = CreateFrame("StatusBar", "ForeverPrestigeXPBar", UIParent)
        bar:SetSize(settings.prestigeBarWidth or 320, settings.prestigeBarHeight or 18)
        bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
        bar:SetFrameStrata("HIGH")
        bar:SetMinMaxValues(0, 1)
        bar:SetValue(0)
        bar:SetMovable(true)
        bar:EnableMouse(false)
        bar:RegisterForDrag("LeftButton")
        bar:SetClampedToScreen(true)

        local bg = bar:CreateTexture(nil, "BACKGROUND")
        bg:SetTexture("Interface\\Buttons\\WHITE8X8")
        bg:SetVertexColor(0.012, 0.016, 0.024, 0.94)
        bg:SetPoint("TOPLEFT", bar, "TOPLEFT", -2, 2)
        bg:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", 2, -2)

        local inset = bar:CreateTexture(nil, "BORDER")
        inset:SetTexture("Interface\\Buttons\\WHITE8X8")
        inset:SetVertexColor(0.045, 0.05, 0.062, 1)
        inset:SetAllPoints(bar)

        local topLine = bar:CreateTexture(nil, "ARTWORK")
        topLine:SetTexture("Interface\\Buttons\\WHITE8X8")
        topLine:SetVertexColor(1, 0.84, 0.52, 0.65)
        topLine:SetPoint("TOPLEFT", bar, "TOPLEFT", 0, 0)
        topLine:SetPoint("TOPRIGHT", bar, "TOPRIGHT", 0, 0)
        topLine:SetHeight(1)

        local bottomLine = bar:CreateTexture(nil, "ARTWORK")
        bottomLine:SetTexture("Interface\\Buttons\\WHITE8X8")
        bottomLine:SetVertexColor(0.02, 0.02, 0.025, 0.95)
        bottomLine:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", 0, 0)
        bottomLine:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", 0, 0)
        bottomLine:SetHeight(1)

        bar.value = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        bar.value:SetPoint("LEFT", bar, "LEFT", 9, 0)
        bar.value:SetJustifyH("LEFT")
        bar.percent = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        bar.percent:SetPoint("RIGHT", bar, "RIGHT", -9, 0)
        bar.percent:SetJustifyH("RIGHT")
        bar:SetScript("OnDragStart", function(self)
            if self.moveMode then self:StartMoving() end
        end)
        bar:SetScript("OnDragStop", function(self)
            self:StopMovingOrSizing()
        end)
        PRESTIGE_HUD.bar = bar
    end

    if not PRESTIGE_HUD.level then
        local level = CreateFrame("Frame", "ForeverPrestigeLevelHUD", UIParent)
        level:SetSize(112, 112)
        level:SetFrameStrata("HIGH")
        level:SetMovable(true)
        level:EnableMouse(false)
        level:RegisterForDrag("LeftButton")
        level:SetClampedToScreen(true)

        -- A self-contained dark plate with milestone-colored edging. All pieces use
        -- the built-in WHITE8X8 texture so no client-specific icon asset is required.
        level.plate = level:CreateTexture(nil, "BACKGROUND")
        level.plate:SetTexture("Interface\\Buttons\\WHITE8X8")
        level.plate:SetVertexColor(0.012, 0.016, 0.024, 0.88)
        level.plate:SetSize(92, 92)
        level.plate:SetPoint("CENTER", level, "CENTER", 0, 0)

        level.frameParts = {}
        local function AddPrestigeFramePart(point, relativePoint, x, y, width, height)
            local part = level:CreateTexture(nil, "ARTWORK")
            part:SetTexture("Interface\\Buttons\\WHITE8X8")
            part:SetPoint(point, level, relativePoint, x, y)
            part:SetSize(width, height)
            table.insert(level.frameParts, part)
        end
        AddPrestigeFramePart("TOPLEFT", "TOPLEFT", 8, -8, 96, 2)
        AddPrestigeFramePart("BOTTOMLEFT", "BOTTOMLEFT", 8, 8, 96, 2)
        AddPrestigeFramePart("TOPLEFT", "TOPLEFT", 8, -8, 2, 96)
        AddPrestigeFramePart("TOPRIGHT", "TOPRIGHT", -8, -8, 2, 96)
        AddPrestigeFramePart("TOPLEFT", "TOPLEFT", 7, -7, 8, 8)
        AddPrestigeFramePart("TOPRIGHT", "TOPRIGHT", -7, -7, 8, 8)
        AddPrestigeFramePart("BOTTOMLEFT", "BOTTOMLEFT", 7, 7, 8, 8)
        AddPrestigeFramePart("BOTTOMRIGHT", "BOTTOMRIGHT", -7, 7, 8, 8)

        level.label = level:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        level.label:SetPoint("CENTER", level, "CENTER", 0, 20)
        level.label:SetText("PRESTIGE")
        level.label:SetJustifyH("CENTER")
        level.label:SetTextColor(1.00, 0.84, 0.56, 1)
        level.label:SetShadowColor(0, 0, 0, 1)
        level.label:SetShadowOffset(0, -1)

        level.number = level:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        level.number:SetPoint("CENTER", level, "CENTER", 0, 0)
        level.number:SetJustifyH("CENTER")
        level.number:SetTextColor(1, 0.91, 0.72)
        level.number:SetShadowColor(0, 0, 0, 1)
        level.number:SetShadowOffset(1, -1)

        level.tier = level:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        level.tier:SetPoint("CENTER", level, "CENTER", 0, -22)
        level.tier:SetJustifyH("CENTER")
        level.tier:SetText("UNRANKED")
        level.tier:SetShadowColor(0, 0, 0, 1)
        level.tier:SetShadowOffset(0, -1)

        level:SetScript("OnDragStart", function(self)
            if self.moveMode then self:StartMoving() end
        end)
        level:SetScript("OnDragStop", function(self)
            self:StopMovingOrSizing()
        end)
        PRESTIGE_HUD.level = level
    end

    -- Keep the default widgets below the main Prestige window. Also migrate
    -- the old factory positions, which were directly over the center of the UI.
    if settings.prestigeBarX == nil or settings.prestigeBarY == nil
        or (settings.prestigeBarX == 0 and (settings.prestigeBarY == 0 or settings.prestigeBarY == -180)) then
        settings.prestigeBarX, settings.prestigeBarY = 0, -350
    end
    if settings.prestigeLevelX == nil or settings.prestigeLevelY == nil
        or (settings.prestigeLevelX == 0 and (settings.prestigeLevelY == 0 or settings.prestigeLevelY == -140)) then
        settings.prestigeLevelX, settings.prestigeLevelY = 0, -305
    end
    PRESTIGE_HUD.bar:ClearAllPoints()
    PRESTIGE_HUD.bar:SetPoint("CENTER", UIParent, "CENTER", settings.prestigeBarX, settings.prestigeBarY)
    PRESTIGE_HUD.level:ClearAllPoints()
    if settings.prestigeLevelAttachToPlayerFrame and _G.PlayerFrame then
        PRESTIGE_HUD.level:SetPoint("TOPLEFT", _G.PlayerFrame, "BOTTOMLEFT", 0, -7)
    else
        PRESTIGE_HUD.level:SetPoint("CENTER", UIParent, "CENTER", settings.prestigeLevelX, settings.prestigeLevelY)
    end
    UpdatePrestigeHUD()
end

local function SetPrestigeHUDMoveMode(widget, enabled)
    if not widget then return end
    widget.moveMode = enabled and true or false
    widget:EnableMouse(widget.moveMode)
    if widget.moveMode then
        widget:SetMovable(true)
        local settings = GetNotificationSettings()
        if widget == PRESTIGE_HUD.level and settings.prestigeLevelAttachToPlayerFrame then
            local x, y = widget:GetCenter()
            widget:ClearAllPoints()
            if x and y then widget:SetPoint("CENTER", UIParent, "BOTTOMLEFT", x, y) end
            settings.prestigeLevelAttachToPlayerFrame = false
        end
        -- Lift the widget above the main Prestige window so it can be dragged.
        widget:SetFrameStrata("FULLSCREEN_DIALOG")
        widget:SetFrameLevel(100)
        widget:SetAlpha(0.9)
    else
        widget:StopMovingOrSizing()
        widget:SetFrameStrata("HIGH")
        widget:SetAlpha(1)
    end
end

local function SavePrestigeHUDPosition(widget, keyX, keyY)
    if not widget then return end
    local x, y = widget:GetCenter()
    local parentX, parentY = UIParent:GetCenter()
    if x and y and parentX and parentY then
        local settings = GetNotificationSettings()
        settings[keyX], settings[keyY] = x - parentX, y - parentY
        if widget == PRESTIGE_HUD.level then settings.prestigeLevelAttachToPlayerFrame = false end
    end
    SetPrestigeHUDMoveMode(widget, false)
    UpdatePrestigeHUD()
end

local function ReconcilePrestigeProgress(profile)
    local levelsGained = 0
    profile.currentXP = math.max(0, tonumber(profile.currentXP) or 0)
    profile.prestigeLevel = math.max(0, tonumber(profile.prestigeLevel) or 0)

    while profile.currentXP >= GetRequiredXP(profile.prestigeLevel + 1) do
        profile.currentXP = profile.currentXP - GetRequiredXP(profile.prestigeLevel + 1)
        profile.prestigeLevel = profile.prestigeLevel + 1
        levelsGained = levelsGained + 1
    end

    if levelsGained > 0 then
        Print("Prestige XP rebalance applied: +" .. levelsGained
            .. " level(s). Your saved XP was preserved.")
        if profile == ForeverPrestigeDB then
            ShowPrestigeLevelUp(profile.prestigeLevel)
        end
    end
    if profile == ForeverPrestigeDB and RefreshPrestigeUI then
        RefreshPrestigeUI()
    end
end

local function AddXPToProfile(profile, amount, source, skipAchievements, targetName)
    amount = tonumber(amount)

    if not amount or amount <= 0 then
        return
    end

    profile.currentXP = profile.currentXP + amount
    AddHistory(profile, amount, source or "Unknown", targetName)

    local levelsGained = 0

    while profile.currentXP >= GetRequiredXP(profile.prestigeLevel + 1) do
        profile.currentXP = profile.currentXP
            - GetRequiredXP(profile.prestigeLevel + 1)

        profile.prestigeLevel = profile.prestigeLevel + 1
        levelsGained = levelsGained + 1
    end

    if profile == ForeverPrestigeDB then
        ShowFloatingPrestigeXP(amount, targetName)
    end

    if levelsGained > 0 then
        Print("Congratulations! You reached Prestige "
            .. profile.prestigeLevel .. "!")
        if profile == ForeverPrestigeDB then
            ShowPrestigeLevelUp(profile.prestigeLevel)
        end
    end

    if not skipAchievements and CheckAchievements then
        CheckAchievements(profile)
    end

    if profile == ForeverPrestigeDB and RefreshPrestigeUI then
        RefreshPrestigeUI()
    end
end

-- =========================================================
-- ACHIEVEMENT SYSTEM
-- =========================================================

local function GetAchievementProgress(profile, achievement)
    if achievement.type == "stat" then
        if achievement.stat == "completedQuests" then
            return profile.completedQuests or 0
        end

        return profile.stats[achievement.stat] or 0
    end

    if achievement.type == "prestige" then
        return profile.prestigeLevel or 0
    end

    if achievement.type == "accountStat" then
        return tonumber(ForeverPrestigeAccountDB and ForeverPrestigeAccountDB[achievement.stat]) or 0
    end

    if achievement.type == "accountFlag" then
        if achievement.nativeAchievementID then
            local completed = ForeverPrestigeAccountDB
                and ForeverPrestigeAccountDB.legacyAchievementIDs[tostring(achievement.nativeAchievementID)]
            return completed and 1 or 0
        end
        local criteria = ForeverPrestigeAccountDB and ForeverPrestigeAccountDB.legacyDungeonCriteria
        local entry = criteria and criteria[tostring(achievement.criterionID)]
        return entry and entry.completed and 1 or 0
    end

    return 0
end

CheckAchievements = function(profile)
    local unlockedSomething = true

    while unlockedSomething do
        unlockedSomething = false

        for _, achievement in ipairs(ACHIEVEMENTS) do
            local accountWide = achievement.type == "accountStat" or achievement.type == "accountFlag"
            local accountClaimed = accountWide and ForeverPrestigeAccountDB
                and ForeverPrestigeAccountDB.achievementClaims[achievement.id]
            local alreadyUnlocked = profile.achievements[achievement.id]

            if accountClaimed and not alreadyUnlocked then
                profile.achievements[achievement.id] = true
                alreadyUnlocked = true
            end

            if not alreadyUnlocked then
                local progress = GetAchievementProgress(profile, achievement)

                if progress >= achievement.target then
                    profile.achievements[achievement.id] = true
                    if accountWide then
                        ForeverPrestigeAccountDB.achievementClaims[achievement.id] = true
                    end
                    unlockedSomething = true

                    Print("|cff00ff00Achievement unlocked: "
                        .. achievement.name .. "!|r")
                    if profile == ForeverPrestigeDB then
                        PlayAchievementSound(false)
                        ShowAchievementCelebration(achievement)
                    end

                    Print("Reward: " .. achievement.reward
                        .. " Prestige XP.")

                    AddXPToProfile(
                        profile,
                        achievement.reward,
                        "Achievement: " .. achievement.name,
                        true
                    )
                end
            end
        end
    end
end

-- =========================================================
-- QUEST TRACKING
-- =========================================================

local QUEST_REWARD_XP_CACHE = {}

local function CaptureQuestRewardXP()
    -- QUEST_COMPLETE fires while the reward dialog is still open. Capture the
    -- unscaled base reward now; after QUEST_TURNED_IN the quest is no longer
    -- selected and the reward API may return zero.
    if type(GetQuestID) ~= "function" or type(GetQuestLogRewardXP) ~= "function" then
        return
    end

    local idOK, questID = pcall(GetQuestID)
    if not idOK or type(questID) ~= "number" or questID <= 0 then return end

    -- The API returns totalXP first and unmodified baseXP second.
    local xpOK, totalXP, baseXP = pcall(GetQuestLogRewardXP, questID)
    if not xpOK then return end

    baseXP = tonumber(baseXP) or 0
    totalXP = tonumber(totalXP) or 0
    local rewardXP = baseXP > 0 and baseXP or totalXP
    if rewardXP > 0 then
        QUEST_REWARD_XP_CACHE[questID] = math.floor(rewardXP)
    end
end

local function GetQuestPrestigeXP(questID, eventXP)
    local cachedXP = QUEST_REWARD_XP_CACHE[questID]
    QUEST_REWARD_XP_CACHE[questID] = nil
    if cachedXP and cachedXP > 0 then
        return math.floor(cachedXP)
    end

    -- QUEST_TURNED_IN supplies the exact quest XP reward when the client
    -- exposes it. Never guess or substitute a multiplied character XP value.
    local awardedXP = tonumber(eventXP) or 0
    if awardedXP > 0 then return math.floor(awardedXP) end
    return 0
end

local LEGACY_DUNGEON_CRITERIA_LOOKUP = {}

local function AddNativeAchievementByID(achievementID, forceCompleted)
    if type(achievementID) ~= "number" or achievementID <= 0
        or type(GetAchievementInfo) ~= "function" then
        return false
    end

    -- WoW Forever exposes GetAchievementInfo(categoryID, index) as a
    -- no-return overload. Metadata must be queried with the achievement ID.
    local infoOK, nativeID, achievementName, points, completed,
        month, day, year, description, flags, icon, rewardText,
        isGuild, wasEarnedByMe, earnedBy, isStatistic =
        pcall(GetAchievementInfo, achievementID)

    if not infoOK or nativeID ~= achievementID then return false end

    local key = tostring(achievementID)
    local meta = ForeverPrestigeAccountDB.legacyAchievementMeta[key] or {}
    meta.name = type(achievementName) == "string" and achievementName
        or ("Legacy Challenge " .. key)
    if type(icon) == "number" and icon > 0 then
        meta.icon = icon
    elseif type(icon) == "string" and icon ~= "" then
        meta.icon = icon
    end
    if type(meta.icon) ~= "number"
        and (type(meta.icon) ~= "string" or meta.icon == "") then
        meta.icon = "Interface\\Icons\\Achievement_General"
    end
    meta.description = type(description) == "string" and description
        or "Complete this native WoW Forever Legacy challenge."
    meta.category = "Legacy"

    if type(GetAchievementCategory) == "function" then
        local categoryOK, categoryID = pcall(GetAchievementCategory, achievementID)
        if categoryOK and type(categoryID) == "number"
            and type(GetCategoryInfo) == "function" then
            local nameOK, categoryName = pcall(GetCategoryInfo, categoryID)
            if nameOK and type(categoryName) == "string" and categoryName ~= "" then
                meta.nativeCategory = categoryName
            end
        end
    end

    local earned = forceCompleted == true
        or completed == true
        or wasEarnedByMe == true
        or meta.completed == true
    meta.completed = earned
    ForeverPrestigeAccountDB.legacyAchievementMeta[key] = meta

    if earned then
        ForeverPrestigeAccountDB.legacyAchievementIDs[key] = true
    end

    if earned and not isStatistic then
        local definitionID = "LEGACY_NATIVE_" .. key
        local exists = false
        for _, definition in ipairs(ACHIEVEMENTS) do
            if definition.id == definitionID then
                exists = true
                break
            end
        end
        if not exists then
            ACHIEVEMENTS[#ACHIEVEMENTS + 1] = {
                id = definitionID,
                icon = meta.icon,
                category = "Legacy",
                name = meta.name,
                description = meta.description,
                type = "accountFlag",
                nativeAchievementID = achievementID,
                target = 1,
                reward = math.max(10000, math.min(50000,
                    (tonumber(points) or 1) * 10000)),
            }
        end
    end
    return earned
end

local function ImportNativeLegacyAchievements(earnedAchievementID)
    if not ForeverPrestigeAccountDB then return end

    local imported = 0
    if type(earnedAchievementID) == "number" then
        if AddNativeAchievementByID(earnedAchievementID, true) then
            imported = 1
        end
    end

    -- Rebuild definitions for native achievements already imported by an
    -- earlier addon version. The current public API does not expose a way to
    -- enumerate IDs through GetAchievementInfo(categoryID, index).
    for key, earned in pairs(ForeverPrestigeAccountDB.legacyAchievementIDs) do
        if earned then
            local achievementID = tonumber(key)
            if achievementID and achievementID ~= earnedAchievementID then
                AddNativeAchievementByID(achievementID, true)
            end
        end
    end

    local total = 0
    for _ in pairs(ForeverPrestigeAccountDB.legacyAchievementIDs) do
        total = total + 1
    end
    ForeverPrestigeAccountDB.legacyAchievements = total

    -- WoW Forever's three native Spelunker achievements expose each dungeon
    -- wing as a criterion. Their IDs are known, so their criteria can be
    -- imported directly without relying on the unsupported category/index
    -- GetAchievementInfo overload.
    local spelunkerIDs = { 62031, 62032, 62033 }
    for _, achievementID in ipairs(spelunkerIDs) do
        local parentIcon
        if type(GetAchievementInfo) == "function" then
            local parentOK, parentID, parentName, parentPoints, parentCompleted,
                parentMonth, parentDay, parentYear, parentDescription,
                parentFlags, nativeIcon =
                pcall(GetAchievementInfo, achievementID)
            if parentOK and (type(nativeIcon) == "string" or type(nativeIcon) == "number") then
                parentIcon = nativeIcon
            end
        end

        if type(GetAchievementNumCriteria) == "function"
            and type(GetAchievementCriteriaInfo) == "function" then
            local criteriaOK, criteriaCount = pcall(GetAchievementNumCriteria, achievementID)
            if criteriaOK and type(criteriaCount) == "number" then
                for index = 1, criteriaCount do
                    local infoOK, criteriaName, criteriaType, completed,
                        quantity, required, charName, flags, assetID,
                        quantityString, criteriaID =
                        pcall(GetAchievementCriteriaInfo, achievementID, index)
                    if infoOK and type(criteriaName) == "string" and criteriaName ~= "" then
                        local key = tostring(criteriaID or (achievementID .. "_" .. index))
                        LEGACY_DUNGEON_CRITERIA_LOOKUP[key] = true
                        local entry = ForeverPrestigeAccountDB.legacyDungeonCriteria[key]
                            or { name = criteriaName, achievementID = achievementID, index = index }
                        entry.name = criteriaName
                        entry.completed = entry.completed or completed == true
                            or (tonumber(required) and tonumber(required) > 0
                                and tonumber(quantity) and tonumber(quantity) >= tonumber(required))
                        ForeverPrestigeAccountDB.legacyDungeonCriteria[key] = entry

                        local definitionID = "LEGACY_DUNGEON_" .. key
                        local exists = false
                        for _, definition in ipairs(ACHIEVEMENTS) do
                            if definition.id == definitionID then
                                exists = true
                                break
                            end
                        end
                        if not exists then
                            ACHIEVEMENTS[#ACHIEVEMENTS + 1] = {
                                id = definitionID,
                                icon = parentIcon or "Interface/Icons/Achievement_Dungeon",
                                category = "Dungeons & Raids",
                                name = criteriaName,
                                description = "Complete " .. criteriaName
                                    .. " (native WoW Forever Legacy challenge).",
                                type = "accountFlag",
                                criterionID = key,
                                target = 1,
                                reward = 7500,
                            }
                        end
                    end
                end
            end
        end
    end

    local dungeonCriteriaCount = 0
    for _, entry in pairs(ForeverPrestigeAccountDB.legacyDungeonCriteria) do
        if entry.completed then dungeonCriteriaCount = dungeonCriteriaCount + 1 end
    end
    ForeverPrestigeAccountDB.legacyDungeonCriteriaCount = dungeonCriteriaCount

    if imported > 0 then
        Print("Imported a newly earned native achievement.")
    end
    CheckAchievements(ForeverPrestigeDB)
end

local function RegisterVisitedZone()
    if type(GetRealZoneText) ~= "function" then return end
    local zoneName = GetRealZoneText()
    if type(zoneName) ~= "string" or zoneName == "" then return end
    local key = string.lower(zoneName)
    if ForeverPrestigeDB.visitedZoneIDs[key] then return end
    ForeverPrestigeDB.visitedZoneIDs[key] = true
    ForeverPrestigeDB.stats.visitedZones = (ForeverPrestigeDB.stats.visitedZones or 0) + 1
    CheckAchievements(ForeverPrestigeDB)
end

local function ImportCompletedQuests(profile, completedIDs)
    if not profile or type(completedIDs) ~= "table" then return 0 end
    profile.completedQuestIDs = profile.completedQuestIDs or {}

    local imported = 0
    for key, value in pairs(completedIDs) do
        local questID
        if type(key) == "number" and value == true then
            questID = key
        elseif type(value) == "number" then
            questID = value
        elseif type(key) == "number" and type(value) == "string" then
            questID = tonumber(value)
        end

        if questID and questID > 0 then
            local questKey = tostring(questID)
            if not profile.completedQuestIDs[questKey] then
                profile.completedQuestIDs[questKey] = true
                imported = imported + 1
            end
        end
    end

    local total = 0
    for _ in pairs(profile.completedQuestIDs) do total = total + 1 end
    local countChanged = total ~= (tonumber(profile.completedQuests) or 0)
    profile.completedQuests = total

    if imported > 0 then
        Print("Imported " .. FormatNumber(imported)
            .. " previously completed quests (" .. FormatNumber(total)
            .. " unique quests total).")
    end
    if imported > 0 or countChanged then
        CheckAchievements(profile)
        if RefreshPrestigeUI then RefreshPrestigeUI() end
    end

    return imported
end

local function SyncCompletedQuests()
    if type(C_QuestLog) == "table"
        and type(C_QuestLog.GetAllCompletedQuestIDs) == "function" then
        local ok, questIDs = pcall(C_QuestLog.GetAllCompletedQuestIDs)
        if ok and type(questIDs) == "table" then
            local imported = ImportCompletedQuests(ForeverPrestigeDB, questIDs)
            if imported > 0 then return imported end
        end
    end

    -- WoW Forever's classic API fills a caller-provided table.
    if type(GetQuestsCompleted) == "function" then
        local ok, returned = pcall(GetQuestsCompleted)
        if ok and type(returned) == "table" then
            local imported = ImportCompletedQuests(ForeverPrestigeDB, returned)
            if imported > 0 then return imported end
        else
            local completedIDs = {}
            local tableOK, tableReturned = pcall(GetQuestsCompleted, completedIDs)
            if tableOK then
                if type(tableReturned) == "table" then completedIDs = tableReturned end
                local imported = ImportCompletedQuests(ForeverPrestigeDB, completedIDs)
                if imported > 0 then return imported end
            end
        end
    end

    -- Query the server when this legacy fallback is available.
    if type(QueryQuestsCompleted) == "function" then pcall(QueryQuestsCompleted) end
    return 0
end

local function RegisterQuest(profile, questID, questXP)
    if not questID then
        return false
    end

    local questKey = tostring(questID)

    if profile.completedQuestIDs[questKey] then
        return false
    end

    profile.completedQuestIDs[questKey] = true
    profile.completedQuests = profile.completedQuests + 1

    questXP = math.max(0, math.floor(tonumber(questXP) or 0))
    if questXP > 0 then
        AddXPToProfile(profile, questXP, "Quest", true)
    end
    CheckAchievements(profile)

    return true
end

-- =========================================================
-- KILL XP SYSTEM
-- =========================================================

-- Initial values only. These can be rebalanced later.
local KILL_REWARDS = {
    normal = {
        xp = 100,
        stat = "normalKills",
        label = "Normal",
    },
    elite = {
        xp = 300,
        stat = "eliteKills",
        label = "Elite",
    },
    rare = {
        xp = 1000,
        stat = "rareKills",
        label = "Rare",
    },
    rareelite = {
        xp = 1000,
        stat = "rareEliteKills",
        label = "Rare Elite",
    },
    worldboss = {
        xp = 1000,
        stat = "worldBossKills",
        label = "World Boss",
    },
    minus = {
        xp = 100,
        stat = "normalKills",
        label = "Normal",
    },
}

local MAX_RECENT_KILLS = 100

local function HasRecentKill(profile, targetGUID)
    return profile.recentKillGUIDs[targetGUID] == true
end

local function RememberKill(profile, targetGUID)
    profile.recentKillGUIDs[targetGUID] = true
    table.insert(profile.recentKillOrder, targetGUID)

    while #profile.recentKillOrder > MAX_RECENT_KILLS do
        local oldestGUID = table.remove(profile.recentKillOrder, 1)
        profile.recentKillGUIDs[oldestGUID] = nil
    end
end

local function RegisterKill(profile, targetGUID, classification, creatureName)
    if not targetGUID or targetGUID == "" then
        return false
    end

    if HasRecentKill(profile, targetGUID) then
        return false
    end

    local reward = KILL_REWARDS[classification]

    if not reward then
        return false
    end

    RememberKill(profile, targetGUID)

    profile.stats.kills = profile.stats.kills + 1
    profile.stats[reward.stat] = profile.stats[reward.stat] + 1

    AddXPToProfile(
        profile,
        reward.xp,
        "Kill: " .. reward.label,
        true,
        creatureName or "Unknown creature"
    )

    CheckAchievements(profile)

    return true
end

-- Runtime diagnostics for the real kill event sources.
local KILL_EVENT_DIAGNOSTICS = {
    partyKillEvents = 0,
    unitDiedEvents = 0,
    creditedKills = 0,
    duplicateKills = 0,
    hiddenGUIDs = 0,
    invalidGUIDs = 0,
    ignoredPlayerDeaths = 0,
    ignoredOutsideGroupInstance = 0,
    ignoredTrivial = 0,
    anonymousCreditedKills = 0,
    ignoredWhileGroupMemberDead = 0,
    ignoredUnknownGroupState = 0,
    unitFlagsEvents = 0,
    targetDiedEvents = 0,
    nameplateFlagKills = 0,
}

local function IsSecretValue(value)
    -- Secret values must be checked before type tests or comparisons.
    if type(issecretvalue) ~= "function" then
        return false
    end

    local ok, secret = pcall(issecretvalue, value)
    return not ok or secret == true
end

local function IsReadableGUID(value)
    -- Forever can mark unit identity payloads as secret in restricted contexts.
    if IsSecretValue(value) then
        return false
    end

    return type(value) == "string" and value ~= ""
end

local function GetReadableUnitName(unit)
    if not unit or type(UnitName) ~= "function" then return nil end
    local ok, name = pcall(UnitName, unit)
    if ok and not IsSecretValue(name) and type(name) == "string" and name ~= "" then
        return name
    end
    return nil
end

-- Cache names while nameplates are alive. In WoW Forever, UNIT_DIED
-- can arrive after the unit token/GUID has become unreadable.
local NAMEPLATE_NAME_CACHE = {}
local NAMEPLATE_GUID_NAME_CACHE = {}

-- Encounter events provide a client-authoritative boss signal even when
-- UnitIsBossMob/UnitClassification only report "elite".
local ACTIVE_ENCOUNTER = nil
local ENCOUNTER_KILL_SERIAL = 0

local function NormalizeCreatureName(name)
    if type(name) ~= "string" then return nil end
    return string.lower((name:gsub("^%s+", ""):gsub("%s+$", "")))
end

local function IsActiveEncounterBoss(name)
    if not ACTIVE_ENCOUNTER or not name then return false end
    local normalized = NormalizeCreatureName(name)
    if normalized and ACTIVE_ENCOUNTER.normalizedName
        and normalized == ACTIVE_ENCOUNTER.normalizedName then
        return true
    end
    return false
end

local function CacheNameplateName(unit)
    if type(unit) ~= "string" then return nil end
    local name = GetReadableUnitName(unit)
    if not name then return NAMEPLATE_NAME_CACHE[unit] end

    NAMEPLATE_NAME_CACHE[unit] = name
    if type(UnitGUID) == "function" then
        local ok, guid = pcall(UnitGUID, unit)
        if ok and IsReadableGUID(guid) then
            NAMEPLATE_GUID_NAME_CACHE[guid] = name
        end
    end
    return name
end

local function GetCachedNameplateName(unit)
    if type(unit) ~= "string" then return nil end
    return GetReadableUnitName(unit) or NAMEPLATE_NAME_CACHE[unit]
end

local function GetNameplateNameForGUID(targetGUID)
    if not IsReadableGUID(targetGUID) then return nil end
    if NAMEPLATE_GUID_NAME_CACHE[targetGUID] then
        return NAMEPLATE_GUID_NAME_CACHE[targetGUID]
    end
    if type(UnitGUID) ~= "function" then return nil end

    -- Check common unit tokens first. UnitTokenFromGUID is not consistently
    -- implemented by the Forever client, and a mob may still be target/mouseover
    -- after its nameplate token has disappeared.
    local units = {
        "target", "mouseover", "focus", "softenemy",
        "pettarget", "targettarget",
    }
    for i = 1, 4 do
        units[#units + 1] = "party" .. i .. "target"
    end
    for i = 1, 40 do
        units[#units + 1] = "raid" .. i .. "target"
    end
    for i = 1, 40 do
        units[#units + 1] = "nameplate" .. i
    end

    for _, unit in ipairs(units) do
        local ok, guid = pcall(UnitGUID, unit)
        if ok and not IsSecretValue(guid) and guid == targetGUID then
            local name = CacheNameplateName(unit) or GetReadableUnitName(unit)
            if name then
                NAMEPLATE_GUID_NAME_CACHE[targetGUID] = name
                return name
            end
        end
    end
    return nil
end

local function GetKillClassification(targetGUID)
    -- Resolve the live unit before asking for boss/classification metadata.
    -- UnitClassification alone reports many dungeon bosses as ordinary elite.
    local unitToken
    if type(UnitTokenFromGUID) == "function" and type(UnitGUID) == "function" then
        local tokenOK, token = pcall(UnitTokenFromGUID, targetGUID)
        if tokenOK and type(token) == "string" then
            local guidOK, resolvedGUID = pcall(UnitGUID, token)
            if guidOK and not IsSecretValue(resolvedGUID)
                and resolvedGUID == targetGUID then
                unitToken = token
            end
        end
    end

    local creatureName = GetReadableUnitName(unitToken)
        or GetNameplateNameForGUID(targetGUID)
    local normalizedName = NormalizeCreatureName(creatureName)
    if IsActiveEncounterBoss(creatureName)
        or (normalizedName and KNOWN_BOSS_NAMES[normalizedName]) then
        return "worldboss", unitToken
    end

    if unitToken and type(UnitIsBossMob) == "function" then
        local bossOK, isBoss = pcall(UnitIsBossMob, unitToken)
        if bossOK and not IsSecretValue(isBoss) and isBoss == true then
            return "worldboss", unitToken
        end
    end

    if unitToken and type(UnitClassification) == "function" then
        local classOK, classification = pcall(UnitClassification, unitToken)
        if classOK and not IsSecretValue(classification)
            and type(classification) == "string" then
            return classification, unitToken
        end
    end

    return "normal", unitToken
end

-- Returns true/false only when every current group member can be checked.
-- nil means the roster state is restricted or could not be read safely.
local function AreGroupMembersDead()
    if type(UnitExists) ~= "function"
        or type(UnitIsDeadOrGhost) ~= "function" then
        return nil
    end

    local units = {}
    if IsInRaid and IsInRaid() then
        for i = 1, 40 do
            units[#units + 1] = "raid" .. i
        end
    else
        units[#units + 1] = "player"
        for i = 1, 4 do
            units[#units + 1] = "party" .. i
        end
    end

    for _, unit in ipairs(units) do
        local existsOK, exists = pcall(UnitExists, unit)
        if not existsOK or IsSecretValue(exists) then
            return nil
        end

        if exists then
            local deadOK, isDead = pcall(UnitIsDeadOrGhost, unit)
            if not deadOK or IsSecretValue(isDead) then
                return nil
            end
            if isDead then
                return true
            end
        end
    end

    return false
end

local ANONYMOUS_NAMEPLATE_CREDITED = {}
local NAMEPLATE_DIAGNOSTICS = {
    scans = 0,
    deadPlatesFound = 0,
    classifiedKills = 0,
    scanMisses = 0,
    bossFlagsDetected = 0,
    bossNameMatches = 0,
    byClass = { normal = 0, elite = 0, rare = 0, rareelite = 0, worldboss = 0, minus = 0 },
}

local function ResetNameplateCredit(unit)
    if type(unit) == "string" then
        ANONYMOUS_NAMEPLATE_CREDITED[unit] = nil
        CacheNameplateName(unit)
    end
end

-- During a restricted UNIT_DIED event, the event GUID can be secret while
-- the corresponding dead nameplate still exposes its classification.

-- Some classic dungeon bosses are exposed by this client as ordinary "elite"
-- nameplates and do not set UnitIsBossMob. Use explicit name fallbacks only
-- for confirmed bosses; keep all other elite mobs classified as Elite.
local KNOWN_BOSS_NAMES = {
    ["pyroguard emberseer"] = true,
    ["general drakkisath"] = true,
}

local function GetNameplateKillClassification(unit)
    local encounterName = GetReadableUnitName(unit)
    if IsActiveEncounterBoss(encounterName) then
        return "worldboss"
    end
    local creatureName = GetReadableUnitName(unit)
    if creatureName and KNOWN_BOSS_NAMES[string.lower(creatureName)] then
        NAMEPLATE_DIAGNOSTICS.bossNameMatches =
            NAMEPLATE_DIAGNOSTICS.bossNameMatches + 1
        return "worldboss"
    end
    -- Forever exposes UnitIsBossMob in API 1.60.1. This is separate
    -- from UnitClassification: classic dungeon bosses can still be "elite".
    if type(UnitIsBossMob) == "function" then
        local bossOK, isBoss = pcall(UnitIsBossMob, unit)
        if bossOK and not IsSecretValue(isBoss) and isBoss == true then
            NAMEPLATE_DIAGNOSTICS.bossFlagsDetected =
                NAMEPLATE_DIAGNOSTICS.bossFlagsDetected + 1
            return "worldboss"
        end
    end

    if type(UnitClassification) == "function" then
        local classOK, classification = pcall(UnitClassification, unit)
        if classOK and not IsSecretValue(classification)
            and type(classification) == "string"
            and KILL_REWARDS[classification] then
            return classification
        end
    end
    return nil
end

local function FindDeadNameplateClassification()
    if type(UnitExists) ~= "function"
        or type(UnitIsDeadOrGhost) ~= "function" then
        return nil
    end

    NAMEPLATE_DIAGNOSTICS.scans = NAMEPLATE_DIAGNOSTICS.scans + 1
    for i = 1, 40 do
        local unit = "nameplate" .. i
        local existsOK, exists = pcall(UnitExists, unit)
        if existsOK and not IsSecretValue(exists) and exists
            and not ANONYMOUS_NAMEPLATE_CREDITED[unit] then
            local deadOK, dead = pcall(UnitIsDeadOrGhost, unit)
            if deadOK and not IsSecretValue(dead) and dead then
                NAMEPLATE_DIAGNOSTICS.deadPlatesFound =
                    NAMEPLATE_DIAGNOSTICS.deadPlatesFound + 1
                if type(UnitCanAttack) == "function" then
                    local attackOK, canAttack = pcall(UnitCanAttack, "player", unit)
                    if not attackOK or IsSecretValue(canAttack) or not canAttack then
                        -- Do not infer an NPC kill from a friendly/dead player plate.
                        ANONYMOUS_NAMEPLATE_CREDITED[unit] = true
                    else
                        local classification = GetNameplateKillClassification(unit)
                        -- Even if the client hides classification metadata,
                        -- keep the visible dead hostile plate as the name source.
                        ANONYMOUS_NAMEPLATE_CREDITED[unit] = true
                        return classification or "normal", unit
                    end
                else
                    local classification = GetNameplateKillClassification(unit)
                    ANONYMOUS_NAMEPLATE_CREDITED[unit] = true
                    return classification or "normal", unit
                end
            end
        end
    end

    NAMEPLATE_DIAGNOSTICS.scanMisses = NAMEPLATE_DIAGNOSTICS.scanMisses + 1
    return nil
end

local function RegisterAnonymousKill(classification, nameplateUnit)
    local reward = KILL_REWARDS[classification] or KILL_REWARDS.normal
    -- Creature names are intentionally omitted for non-boss kill notifications.
    -- Keep the encounter name only for a confirmed boss kill.
    local creatureName = classification == "worldboss"
        and GetCachedNameplateName(nameplateUnit) or nil
    if not reward then return false end

    ForeverPrestigeDB.stats.kills = ForeverPrestigeDB.stats.kills + 1
    ForeverPrestigeDB.stats[reward.stat] =
        ForeverPrestigeDB.stats[reward.stat] + 1
    AddXPToProfile(ForeverPrestigeDB, reward.xp, "Kill: " .. reward.label, true, creatureName)
    if classification == "worldboss" and IsActiveEncounterBoss(creatureName) then
        ACTIVE_ENCOUNTER.bossKillCredited = true
    end
    CheckAchievements(ForeverPrestigeDB)

    KILL_EVENT_DIAGNOSTICS.creditedKills =
        KILL_EVENT_DIAGNOSTICS.creditedKills + 1
    KILL_EVENT_DIAGNOSTICS.anonymousCreditedKills =
        KILL_EVENT_DIAGNOSTICS.anonymousCreditedKills + 1

    if nameplateUnit then
        NAMEPLATE_DIAGNOSTICS.classifiedKills =
            NAMEPLATE_DIAGNOSTICS.classifiedKills + 1
        NAMEPLATE_DIAGNOSTICS.byClass[classification] =
            (NAMEPLATE_DIAGNOSTICS.byClass[classification] or 0) + 1
    end
    return true
end

local function HandleObservedKill(targetGUID, source)
    if source == "PARTY_KILL" then
        KILL_EVENT_DIAGNOSTICS.partyKillEvents =
            KILL_EVENT_DIAGNOSTICS.partyKillEvents + 1
    elseif source == "UNIT_DIED" then
        KILL_EVENT_DIAGNOSTICS.unitDiedEvents =
            KILL_EVENT_DIAGNOSTICS.unitDiedEvents + 1
    end

    local targetGUIDIsSecret = IsSecretValue(targetGUID)
    if targetGUIDIsSecret then
        KILL_EVENT_DIAGNOSTICS.hiddenGUIDs =
            KILL_EVENT_DIAGNOSTICS.hiddenGUIDs + 1

        -- In restricted instances the victim GUID can be secret. Use only
        -- UNIT_DIED (never both event types) and award a normal-mob point
        -- only while every current group member is verifiably alive.
        if source ~= "UNIT_DIED" then
            return
        end

        local inGroup = IsInGroup and IsInGroup()
        local inInstance = IsInInstance and select(1, IsInInstance())
        if not inGroup or not inInstance then
            KILL_EVENT_DIAGNOSTICS.ignoredOutsideGroupInstance =
                KILL_EVENT_DIAGNOSTICS.ignoredOutsideGroupInstance + 1
            return
        end

        local groupHasDeadMember = AreGroupMembersDead()
        if groupHasDeadMember == nil then
            KILL_EVENT_DIAGNOSTICS.ignoredUnknownGroupState =
                KILL_EVENT_DIAGNOSTICS.ignoredUnknownGroupState + 1
            return
        elseif groupHasDeadMember then
            KILL_EVENT_DIAGNOSTICS.ignoredWhileGroupMemberDead =
                KILL_EVENT_DIAGNOSTICS.ignoredWhileGroupMemberDead + 1
            return
        end

        local classification, nameplateUnit = FindDeadNameplateClassification()
        if classification then
            RegisterAnonymousKill(classification, nameplateUnit)
        else
            -- Preserve the existing fallback if the death is not represented
            -- by a readable dead nameplate. Its classification is unknowable.
            RegisterAnonymousKill("normal", false)
        end
        return
    end

    if type(targetGUID) ~= "string" or targetGUID == "" then
        KILL_EVENT_DIAGNOSTICS.invalidGUIDs =
            KILL_EVENT_DIAGNOSTICS.invalidGUIDs + 1
        return
    end

    -- Player deaths are not NPC kills and must never award Prestige XP.
    if targetGUID:match("^Player%-") then
        KILL_EVENT_DIAGNOSTICS.ignoredPlayerDeaths =
            KILL_EVENT_DIAGNOSTICS.ignoredPlayerDeaths + 1
        return
    end

    -- UNIT_DIED has no killer attribution. In an instance with a party,
    -- deaths belong to the current group run; outside that context it could
    -- count unrelated players' kills in the open world.
    if source == "UNIT_DIED" then
        local inGroup = IsInGroup and IsInGroup()
        local inInstance = IsInInstance and select(1, IsInInstance())
        if not inGroup or not inInstance then
            KILL_EVENT_DIAGNOSTICS.ignoredOutsideGroupInstance =
                KILL_EVENT_DIAGNOSTICS.ignoredOutsideGroupInstance + 1
            return
        end
    end

    local classification, unitToken = GetKillClassification(targetGUID)
    local creatureName = GetReadableUnitName(unitToken) or GetNameplateNameForGUID(targetGUID)
    if IsActiveEncounterBoss(creatureName) then
        classification = "worldboss"
    end
    if classification == "trivial" then
        KILL_EVENT_DIAGNOSTICS.ignoredTrivial =
            KILL_EVENT_DIAGNOSTICS.ignoredTrivial + 1
        return
    end

    -- UNIT_DIED and PARTY_KILL may report the same victim. RegisterKill
    -- de-duplicates by GUID, so whichever event arrives first wins.
    if RegisterKill(ForeverPrestigeDB, targetGUID, classification,
        classification == "worldboss" and creatureName or nil) then
        if classification == "worldboss" and IsActiveEncounterBoss(creatureName) then
            ACTIVE_ENCOUNTER.bossKillCredited = true
        end
        KILL_EVENT_DIAGNOSTICS.creditedKills =
            KILL_EVENT_DIAGNOSTICS.creditedKills + 1
    else
        KILL_EVENT_DIAGNOSTICS.duplicateKills =
            KILL_EVENT_DIAGNOSTICS.duplicateKills + 1
    end
end

local function HandlePartyKill(attackerGUID, targetGUID)
    -- PARTY_KILL is a killing-blow signal. It is supplemental; healer and
    -- support credit in grouped instances comes from UNIT_DIED.
    if UnitLevel("player") < 60 then
        return
    end
    HandleObservedKill(targetGUID, "PARTY_KILL")
end

local function HandleUnitDied(targetGUID)
    if UnitLevel("player") < 60 then
        return
    end
    HandleObservedKill(targetGUID, "UNIT_DIED")
end

-- PLAYER_TARGET_DIED is a separate, documented event. It provides a useful
-- solo fallback when the target's GUID is still readable after death.
local function HandlePlayerTargetDied()
    KILL_EVENT_DIAGNOSTICS.targetDiedEvents =
        KILL_EVENT_DIAGNOSTICS.targetDiedEvents + 1
    if UnitLevel("player") < 60 then return end
    if type(UnitExists) ~= "function" or type(UnitIsDeadOrGhost) ~= "function"
        or type(UnitCanAttack) ~= "function" or type(UnitGUID) ~= "function" then
        return
    end

    local existsOK, exists = pcall(UnitExists, "target")
    if not existsOK or IsSecretValue(exists) or not exists then return end
    local attackOK, hostile = pcall(UnitCanAttack, "player", "target")
    if not attackOK or IsSecretValue(hostile) or not hostile then return end
    local deadOK, dead = pcall(UnitIsDeadOrGhost, "target")
    if not deadOK or IsSecretValue(dead) or not dead then return end
    local guidOK, guid = pcall(UnitGUID, "target")
    if not guidOK then return end
    HandleObservedKill(guid, "PLAYER_TARGET_DIED")
end

-- UNIT_FLAGS fires when a unit's flags change. On Forever, a hostile
-- nameplate can expose its dead state even when no readable GUID is supplied.
-- Restrict this fallback to grouped instances, where the whole party shares
-- kill credit, and de-duplicate each nameplate until it is reused.
local function HandleUnitFlags(unit)
    KILL_EVENT_DIAGNOSTICS.unitFlagsEvents =
        KILL_EVENT_DIAGNOSTICS.unitFlagsEvents + 1
    if UnitLevel("player") < 60 or type(unit) ~= "string"
        or not unit:match("^nameplate%d+$")
        or ANONYMOUS_NAMEPLATE_CREDITED[unit] then
        return
    end
    if not (IsInGroup and IsInGroup())
        or not (IsInInstance and select(1, IsInInstance())) then
        return
    end
    local existsOK, exists = pcall(UnitExists, unit)
    if not existsOK or IsSecretValue(exists) or not exists then return end
    local attackOK, hostile = pcall(UnitCanAttack, "player", unit)
    if not attackOK or IsSecretValue(hostile) or not hostile then return end
    local deadOK, dead = pcall(UnitIsDeadOrGhost, unit)
    if not deadOK or IsSecretValue(dead) or not dead then return end

    local groupHasDeadMember = AreGroupMembersDead()
    if groupHasDeadMember ~= false then return end
    local classification = GetNameplateKillClassification(unit) or "normal"
    ANONYMOUS_NAMEPLATE_CREDITED[unit] = true
    if RegisterAnonymousKill(classification, unit) then
        KILL_EVENT_DIAGNOSTICS.nameplateFlagKills =
            KILL_EVENT_DIAGNOSTICS.nameplateFlagKills + 1
    end
end
-- Test-only kill simulation. It does not depend on a real unit target.
local function RegisterTestKill(profile, classification)
    classification = string.lower(classification or "normal")
    local reward = KILL_REWARDS[classification]

    if not reward then
        Print("Usage: /prestige test kill normal|elite|rare|rareelite|worldboss")
        return
    end

    profile.stats.kills = profile.stats.kills + 1
    profile.stats[reward.stat] = profile.stats[reward.stat] + 1

    AddXPToProfile(
        profile,
        reward.xp,
        "Test Kill: " .. reward.label,
        true
    )

    CheckAchievements(profile)
    Print("Test kill registered: " .. reward.label .. ".")
end

-- =========================================================
-- DISPLAY
-- =========================================================

FormatNumber = function(number)
    local formatted = tostring(number)
    local result

    repeat
        formatted, result = formatted:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
    until result == 0

    return formatted
end

local function ShowStatus(profile, label)
    profile = profile or {}
    profile.achievements = profile.achievements or {}
    profile.stats = profile.stats or {}
    profile.prestigeLevel = tonumber(profile.prestigeLevel) or 0
    profile.currentXP = tonumber(profile.currentXP) or 0
    profile.completedQuests = tonumber(profile.completedQuests) or 0

    local required = GetRequiredXP(profile.prestigeLevel + 1)

    local unlocked = 0

    for _, achievement in ipairs(ACHIEVEMENTS) do
        if profile.achievements[achievement.id] then
            unlocked = unlocked + 1
        end
    end

    Print("----- " .. label .. " -----")
    Print("Prestige Level: " .. profile.prestigeLevel)
    Print("Prestige XP: " .. FormatNumber(profile.currentXP)
        .. " / " .. FormatNumber(required))
    Print("Completed unique quests: "
        .. FormatNumber(profile.completedQuests))
    Print("Kills: " .. FormatNumber(profile.stats.kills or 0))
    Print("Achievements: " .. unlocked .. " / " .. #ACHIEVEMENTS)
end

local function ShowAchievements(profile)
    profile = profile or {}
    profile.achievements = profile.achievements or {}
    profile.stats = profile.stats or {}

    Print("----- ACHIEVEMENTS -----")

    local currentCategory = nil

    for _, achievement in ipairs(ACHIEVEMENTS) do
        if achievement.category ~= currentCategory then
            currentCategory = achievement.category
            Print("|cffffff00" .. currentCategory .. "|r")
        end

        local progress = GetAchievementProgress(profile, achievement)
        local unlocked = profile.achievements[achievement.id]

        local status

        if unlocked then
            status = "|cff00ff00COMPLETED|r"
        else
            status = FormatNumber(math.min(progress, achievement.target))
                .. " / " .. FormatNumber(achievement.target)
        end

        Print((unlocked and "|cff00ff00[✓]|r " or "|cff888888[ ]|r ")
            .. achievement.name .. " - " .. status)
    end
end

local function ShowHistory(profile)
    profile = profile or {}
    profile.history = profile.history or {}

    Print("----- XP HISTORY -----")

    if #profile.history == 0 then
        Print("No XP history yet.")
        return
    end

    for _, entry in ipairs(profile.history) do
        Print("+" .. entry.amount .. " XP | "
            .. entry.source .. " | " .. entry.time)
    end
end

-- =========================================================
-- MAIN PRESTIGE UI
-- =========================================================

local prestigeUI = nil

local UI_COLORS = {
    gold = { 0.88, 0.68, 0.28, 1 },
    goldDim = { 0.48, 0.35, 0.15, 1 },
    text = { 0.88, 0.86, 0.81, 1 },
    muted = { 0.58, 0.56, 0.52, 1 },
    green = { 0.35, 0.78, 0.43, 1 },
    panel = { 0.055, 0.050, 0.043, 0.96 },
    row = { 0.10, 0.09, 0.075, 0.95 },
    rowAlt = { 0.075, 0.068, 0.058, 0.95 },
}

local function SetRegionColor(region, color)
    if region and region.SetTextColor then
        region:SetTextColor(color[1], color[2], color[3], color[4] or 1)
    end
end

local function CreateUITexture(parent, layer, color)
    local texture = parent:CreateTexture(nil, layer or "ARTWORK")
    texture:SetTexture("Interface\\Buttons\\WHITE8X8")
    texture:SetVertexColor(color[1], color[2], color[3], color[4] or 1)
    return texture
end

local function CreateUILabel(parent, text, font, point, relativeTo, relativePoint, x, y, color)
    local label = parent:CreateFontString(nil, "OVERLAY", font or "GameFontHighlight")
    label:SetPoint(point, relativeTo or parent, relativePoint or point, x or 0, y or 0)
    label:SetText(text or "")
    SetRegionColor(label, color or UI_COLORS.text)
    return label
end

local function CreateUIButton(parent, text, width, height, point, relativeTo, relativePoint, x, y, onClick, isTab)
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(width, height)
    button:SetPoint(point, relativeTo or parent, relativePoint or point, x or 0, y or 0)
    button:EnableMouse(true)
    button:RegisterForClicks("LeftButtonUp")

    local bg = CreateUITexture(button, "BACKGROUND", UI_COLORS.row)
    bg:SetAllPoints(button)
    button.background = bg

    local accent = CreateUITexture(button, "ARTWORK", UI_COLORS.goldDim)
    accent:SetPoint("BOTTOMLEFT", button, "BOTTOMLEFT", 0, 0)
    accent:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 0, 0)
    accent:SetHeight(2)
    button.accent = accent

    local label = CreateUILabel(button, text, isTab and "GameFontNormal" or "GameFontHighlight", "CENTER", button, "CENTER", 0, 0, UI_COLORS.text)
    button.label = label

    button:SetScript("OnEnter", function(self)
        self.background:SetVertexColor(0.16, 0.13, 0.09, 1)
        SetRegionColor(self.label, UI_COLORS.gold)
    end)
    button:SetScript("OnLeave", function(self)
        if not self.selected then
            self.background:SetVertexColor(UI_COLORS.row[1], UI_COLORS.row[2], UI_COLORS.row[3], 1)
            SetRegionColor(self.label, UI_COLORS.text)
        end
    end)
    button:SetScript("OnClick", onClick)
    return button
end

local function SetTabSelected(button, selected)
    button.selected = selected
    if selected then
        button.background:SetVertexColor(0.19, 0.15, 0.09, 1)
        button.accent:Show()
        if button.icon then
            button.icon:SetVertexColor(1, 0.88, 0.58, 1)
        elseif button.label then
            SetRegionColor(button.label, UI_COLORS.gold)
        end
    else
        button.background:SetVertexColor(UI_COLORS.row[1], UI_COLORS.row[2], UI_COLORS.row[3], 1)
        button.accent:Hide()
        if button.icon then
            button.icon:SetVertexColor(0.72, 0.70, 0.65, 1)
        elseif button.label then
            SetRegionColor(button.label, UI_COLORS.muted)
        end
    end
end

local function CreateUISideTab(parent, iconPath, tooltip, y, onClick)
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(44, 44)
    button:SetPoint("TOPLEFT", parent, "TOPLEFT", 12, y)
    button:EnableMouse(true)
    button:RegisterForClicks("LeftButtonUp")

    button.background = CreateUITexture(button, "BACKGROUND", UI_COLORS.row)
    button.background:SetAllPoints(button)

    button.accent = CreateUITexture(button, "ARTWORK", UI_COLORS.gold)
    button.accent:SetPoint("TOPLEFT", button, "TOPLEFT", 0, 0)
    button.accent:SetPoint("BOTTOMLEFT", button, "BOTTOMLEFT", 0, 0)
    button.accent:SetWidth(3)
    button.accent:Hide()

    button.icon = button:CreateTexture(nil, "OVERLAY")
    button.icon:SetTexture(iconPath)
    button.icon:SetSize(28, 28)
    button.icon:SetPoint("CENTER", button, "CENTER", 1, 0)
    button.icon:SetVertexColor(0.72, 0.70, 0.65, 1)

    button:SetScript("OnEnter", function(self)
        if not self.selected then
            self.background:SetVertexColor(0.16, 0.13, 0.09, 1)
            self.icon:SetVertexColor(1, 0.88, 0.58, 1)
        end
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(tooltip, 1, 0.82, 0.42)
            GameTooltip:Show()
        end
    end)
    button:SetScript("OnLeave", function(self)
        if GameTooltip then GameTooltip:Hide() end
        if not self.selected then
            self.background:SetVertexColor(UI_COLORS.row[1], UI_COLORS.row[2], UI_COLORS.row[3], 1)
            self.icon:SetVertexColor(0.72, 0.70, 0.65, 1)
        end
    end)
    button:SetScript("OnClick", onClick)
    return button
end

local function CreateUIPage(parent)
    local page = CreateFrame("Frame", nil, parent)
    page:SetPoint("TOPLEFT", parent, "TOPLEFT", 70, -112)
    page:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -16, 18)
    page:SetFrameLevel(parent:GetFrameLevel() + 1)
    page:Hide()
    return page
end

local function CreateStatCard(parent, title, initialValue, x, y, width)
    local card = CreateFrame("Frame", nil, parent)
    card:SetSize(width, 68)
    card:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)

    local bg = CreateUITexture(card, "BACKGROUND", UI_COLORS.panel)
    bg:SetAllPoints(card)

    local line = CreateUITexture(card, "BORDER", UI_COLORS.goldDim)
    line:SetPoint("TOPLEFT", card, "TOPLEFT", 0, 0)
    line:SetPoint("TOPRIGHT", card, "TOPRIGHT", 0, 0)
    line:SetHeight(1)

    CreateUILabel(card, title, "GameFontHighlightSmall", "TOPLEFT", card, "TOPLEFT", 10, -10, UI_COLORS.muted)
    local value = CreateUILabel(card, initialValue or "0", "GameFontNormalLarge", "BOTTOMLEFT", card, "BOTTOMLEFT", 10, 10, UI_COLORS.gold)
    value.ownerFrame = card
    return value
end

local function RegisterPrestigeWindowForEscape(frameName)
    if type(UISpecialFrames) ~= "table" then
        UISpecialFrames = {}
    end
    for _, registeredName in ipairs(UISpecialFrames) do
        if registeredName == frameName then return end
    end
    table.insert(UISpecialFrames, frameName)
end

local function OpenPrestigeUI()
    if not prestigeUI then
        local frame = CreateFrame("Frame", "ForeverPrestigeMainWindow", UIParent)
        RegisterPrestigeWindowForEscape("ForeverPrestigeMainWindow")
        frame:SetSize(620, 560)
        frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        frame:SetFrameStrata("DIALOG")
        frame:SetClampedToScreen(true)
        frame:SetResizable(true)
        frame:EnableMouse(true)
        frame:SetMovable(true)
        frame:RegisterForDrag("LeftButton")
        frame:SetScript("OnDragStart", function(self) self:StartMoving() end)
        frame:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)

        -- Resizing grip in the lower-right corner.
        local resizeGrip = CreateFrame("Button", nil, frame)
        resizeGrip:SetSize(18, 18)
        resizeGrip:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -4, 4)
        resizeGrip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
        resizeGrip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
        resizeGrip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
        resizeGrip:SetFrameLevel(frame:GetFrameLevel() + 10)
        resizeGrip:SetScript("OnMouseDown", function()
            frame:StartSizing("BOTTOMRIGHT")
        end)
        resizeGrip:SetScript("OnMouseUp", function()
            frame:StopMovingOrSizing()
        end)

        local background = CreateUITexture(frame, "BACKGROUND", { 0.025, 0.023, 0.020, 0.985 })
        background:SetAllPoints(frame)

        local header = CreateUITexture(frame, "BORDER", { 0.075, 0.062, 0.043, 1 })
        header:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, -2)
        header:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
        header:SetHeight(82)

        local topLine = CreateUITexture(frame, "ARTWORK", UI_COLORS.goldDim)
        topLine:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, -2)
        topLine:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
        topLine:SetHeight(2)

        local bottomLine = CreateUITexture(frame, "BORDER", UI_COLORS.goldDim)
        bottomLine:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 2, 2)
        bottomLine:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)
        bottomLine:SetHeight(2)

        CreateUILabel(frame, "FOREVER PRESTIGE", "GameFontNormalLarge", "TOPLEFT", frame, "TOPLEFT", 20, -17, UI_COLORS.gold)
        CreateUILabel(frame, "THE JOURNEY DOESN'T END AT LEVEL 60", "GameFontHighlightSmall", "TOPLEFT", frame, "TOPLEFT", 21, -42, UI_COLORS.muted)

        local close = CreateFrame("Button", nil, frame)
        close:SetSize(28, 28)
        close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -10, -10)
        local closeText = CreateUILabel(close, "×", "GameFontNormalLarge", "CENTER", close, "CENTER", 0, 0, UI_COLORS.muted)
        close:SetScript("OnEnter", function() SetRegionColor(closeText, UI_COLORS.gold) end)
        close:SetScript("OnLeave", function() SetRegionColor(closeText, UI_COLORS.muted) end)
        close:SetScript("OnClick", function() frame:Hide() end)

        local tabs = {}
        local pages = {}
        local activeTab = "overview"

        local function ShowTab(name)
            if not pages[name] then return end
            activeTab = name
            for key, page in pairs(pages) do
                if key == name then
                    page:SetFrameLevel(frame:GetFrameLevel() + 1)
                    page:Show()
                    if page.Raise then page:Raise() end
                else
                    page:Hide()
                end
            end
            for key, button in pairs(tabs) do
                SetTabSelected(button, key == name)
            end
        end

        local tabNames = {
            { key = "overview", icon = "Interface\\Icons\\INV_Misc_Map_01", tooltip = "Overview", y = -96 },
            { key = "achievements", icon = "Interface\\Icons\\Achievement_General", tooltip = "Achievements", y = -148 },
            { key = "history", icon = "Interface\\Icons\\INV_Misc_PocketWatch_01", tooltip = "XP History", y = -200 },
            { key = "statistics", icon = "Interface\\Icons\\Achievement_Quests_Completed_08", tooltip = "Statistics", y = -252 },
            { key = "settings", icon = "Interface\\Icons\\Trade_Engineering", tooltip = "Settings", y = -304 },
        }

        for _, info in ipairs(tabNames) do
            local tabKey = info.key
            tabs[tabKey] = CreateUISideTab(
                frame, info.icon, info.tooltip, info.y,
                function() ShowTab(tabKey) end
            )
        end

        for _, info in ipairs(tabNames) do
            pages[info.key] = CreateUIPage(frame)
        end

        -- SETTINGS PAGE: clean, vertically stacked cards inside a scrollable panel.
        local settingsPage = pages.settings
        local settings = GetNotificationSettings()

        local settingsScroll = CreateFrame("ScrollFrame", nil, settingsPage, "UIPanelScrollFrameTemplate")
        settingsScroll:SetPoint("TOPLEFT", settingsPage, "TOPLEFT", 0, -36)
        settingsScroll:SetPoint("BOTTOMRIGHT", settingsPage, "BOTTOMRIGHT", -24, 2)
        settingsScroll:EnableMouseWheel(true)

        local settingsContent = CreateFrame("Frame", nil, settingsScroll)
        settingsContent:SetSize(480, 1120)
        settingsScroll:SetScrollChild(settingsContent)
        settingsScroll:SetScript("OnMouseWheel", function(self, delta)
            local current = self:GetVerticalScroll()
            local maximum = self:GetVerticalScrollRange()
            self:SetVerticalScroll(math.max(0, math.min(maximum, current - delta * 42)))
        end)
        settingsScroll:SetScript("OnSizeChanged", function(self, width)
            settingsContent:SetWidth(math.max(400, width - 4))
        end)

        local function CreateSettingsCard(title, subtitle, y, height)
            local card = CreateFrame("Frame", nil, settingsContent)
            card:SetPoint("TOPLEFT", settingsContent, "TOPLEFT", 4, y)
            card:SetPoint("TOPRIGHT", settingsContent, "TOPRIGHT", -4, y)
            card:SetHeight(height)
            local bg = CreateUITexture(card, "BACKGROUND", { 0.075, 0.068, 0.058, 0.98 })
            bg:SetAllPoints(card)
            local top = CreateUITexture(card, "BORDER", UI_COLORS.goldDim)
            top:SetPoint("TOPLEFT", card, "TOPLEFT", 0, 0)
            top:SetPoint("TOPRIGHT", card, "TOPRIGHT", 0, 0)
            top:SetHeight(2)
            CreateUILabel(card, title, "GameFontNormal", "TOPLEFT", card, "TOPLEFT", 14, -13, UI_COLORS.gold)
            if subtitle and subtitle ~= "" then
                CreateUILabel(card, subtitle, "GameFontHighlightSmall", "TOPLEFT", card, "TOPLEFT", 14, -34, UI_COLORS.muted)
            end
            return card
        end

        local function MakeSettingsButton(parent, text, width, x, y, callback)
            local button = CreateUIButton(parent, text, width, 30, "TOPLEFT", parent, "TOPLEFT", x, y, callback)
            button.background:SetVertexColor(0.12, 0.105, 0.088, 1)
            button.accent:SetVertexColor(UI_COLORS.goldDim[1], UI_COLORS.goldDim[2], UI_COLORS.goldDim[3], 1)
            return button
        end

        -- One reusable, searchable-by-scroll font picker with a live sample preview.
        local activeFontMenu
        local function CreateFontDropdown(parent, x, y, width, selectedIndex, onSelect)
            local button
            button = MakeSettingsButton(parent, "", width, x, y, function()
                if activeFontMenu and activeFontMenu ~= button.fontMenu then
                    activeFontMenu:Hide()
                end
                local menu = button.fontMenu
                if menu:IsShown() then
                    menu:Hide()
                else
                    menu:ClearAllPoints()
                    menu:SetPoint("TOPLEFT", button, "BOTTOMLEFT", 0, -3)
                    menu:Show()
                    activeFontMenu = menu
                end
            end)

            local menu = CreateFrame("Frame", nil, UIParent)
            menu:SetFrameStrata("DIALOG")
            menu:SetFrameLevel(150)
            -- Popups must start hidden; otherwise every font picker creates an
            -- always-visible UIParent frame that can cover pages and block clicks.
            menu:Hide()
            menu:SetSize(286, 286)
            local bg = CreateUITexture(menu, "BACKGROUND", { 0.035, 0.032, 0.028, 0.99 })
            bg:SetAllPoints(menu)
            local border = CreateUITexture(menu, "BORDER", UI_COLORS.goldDim)
            border:SetPoint("TOPLEFT", menu, "TOPLEFT", 0, 0)
            border:SetPoint("TOPRIGHT", menu, "TOPRIGHT", 0, 0)
            border:SetHeight(2)

            local preview = menu:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
            preview:SetPoint("TOPLEFT", menu, "TOPLEFT", 12, -10)
            preview:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -12, -10)
            preview:SetHeight(34)
            preview:SetJustifyH("CENTER")
            preview:SetText("AaBbCc 012345")
            preview:SetTextColor(1, 0.83, 0.38)

            local selectedLabel = menu:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            selectedLabel:SetPoint("TOPLEFT", preview, "BOTTOMLEFT", 0, -2)
            selectedLabel:SetPoint("TOPRIGHT", preview, "BOTTOMRIGHT", 0, -2)
            selectedLabel:SetHeight(16)
            selectedLabel:SetJustifyH("CENTER")
            selectedLabel:SetTextColor(0.78, 0.72, 0.60)

            local scroll = CreateFrame("ScrollFrame", nil, menu, "UIPanelScrollFrameTemplate")
            scroll:SetPoint("TOPLEFT", menu, "TOPLEFT", 8, -66)
            scroll:SetPoint("BOTTOMRIGHT", menu, "BOTTOMRIGHT", -28, 8)
            local content = CreateFrame("Frame", nil, scroll)
            content:SetSize(244, math.max(1, #XP_FONTS * 32))
            scroll:SetScrollChild(content)

            local rows = {}
            local function RefreshPickerLabel()
                local index = math.max(1, math.min(#XP_FONTS, tonumber(selectedIndex()) or 1))
                local font = XP_FONTS[index] or XP_FONTS[1]
                button.label:SetText(font.name .. "  v")
                preview:SetFont(font.path, 22, "OUTLINE")
                selectedLabel:SetText("Selected: " .. font.name)
            end

            for index, fontInfo in ipairs(XP_FONTS) do
                local font = fontInfo
                local row = MakeSettingsButton(content, font.name .. "  AaBb 0123", 244, 0, -((index - 1) * 32), function()
                    onSelect(index)
                    RefreshPickerLabel()
                    menu:Hide()
                    if activeFontMenu == menu then activeFontMenu = nil end
                end)
                row:SetScript("OnEnter", function()
                    preview:SetFont(font.path, 22, "OUTLINE")
                    selectedLabel:SetText(font.name .. "  •  AaBbCc 012345")
                end)
                row:SetScript("OnLeave", function()
                    RefreshPickerLabel()
                end)
                if row.label and row.label.SetFont then
                    row.label:SetFont(font.path, 13, "OUTLINE")
                end
                rows[#rows + 1] = row
            end
            content:SetHeight(math.max(1, #XP_FONTS * 32))
            menu:SetScript("OnHide", function()
                if activeFontMenu == menu then activeFontMenu = nil end
            end)
            button.fontMenu = menu
            button.RefreshFontLabel = RefreshPickerLabel
            RefreshPickerLabel()
            return button
        end

        -- 1. Notifications
        local notificationCard = CreateSettingsCard(
            "NOTIFICATIONS",
            "Choose which on-screen rewards should appear.",
            -6, 112
        )
        local achievementToggle = MakeSettingsButton(notificationCard, "", 218, 14, -58, function()
            settings.showAchievementToast = not settings.showAchievementToast
        end)
        local xpToggle = MakeSettingsButton(notificationCard, "", 220, 238, -58, function()
            settings.showFloatingXP = not settings.showFloatingXP
        end)

        -- 2. Prestige HUD: independently configurable XP bar and level indicator.
        local hudCard = CreateSettingsCard(
            "PRESTIGE HUD",
            "Two independent on-screen widgets. Move each one, then lock its position.",
            -130, 390
        )
        local function HUDButton(parent, text, x, y, callback)
            return MakeSettingsButton(parent, text, 202, x, y, callback)
        end
        local hudBarToggle
        hudBarToggle = HUDButton(hudCard, "", 14, -66, function()
            settings.showPrestigeXPBar = not settings.showPrestigeXPBar
            hudBarToggle.label:SetText("XP BAR: " .. (settings.showPrestigeXPBar and "ON" or "OFF"))
            UpdatePrestigeHUD()
        end)
        local hudBarMove = HUDButton(hudCard, "Move XP bar", 14, -102, function()
            CreatePrestigeHUD()
            SetPrestigeHUDMoveMode(PRESTIGE_HUD.bar, true)
            PRESTIGE_HUD.bar:Show()
        end)
        local hudBarLock = HUDButton(hudCard, "Lock XP bar", 14, -138, function()
            SavePrestigeHUDPosition(PRESTIGE_HUD.bar, "prestigeBarX", "prestigeBarY")
        end)
        local hudBarFont = CreateFontDropdown(hudCard, 14, -174, 202,
            function() return settings.prestigeBarFont end,
            function(index)
                settings.prestigeBarFont = index
                UpdatePrestigeHUD()
            end)
        local hudBarColor
        hudBarColor = HUDButton(hudCard, "Bar color: next", 14, -210, function()
            settings.prestigeBarColor = (settings.prestigeBarColor or 2) % #XP_COLORS + 1
            hudBarColor.label:SetText("Bar: " .. XP_COLORS[settings.prestigeBarColor].name)
            UpdatePrestigeHUD()
        end)
        local hudBarSizeMinus = MakeSettingsButton(hudCard, "−", 38, 14, -246, function()
            settings.prestigeBarScale = math.max(0.65, (settings.prestigeBarScale or 1) - 0.05)
            UpdatePrestigeHUD()
        end)
        local hudBarSizePlus = MakeSettingsButton(hudCard, "+", 38, 60, -246, function()
            settings.prestigeBarScale = math.min(1.8, (settings.prestigeBarScale or 1) + 0.05)
            UpdatePrestigeHUD()
        end)

        local hudLevelToggle
        hudLevelToggle = HUDButton(hudCard, "", 238, -66, function()
            settings.showPrestigeLevelHUD = not settings.showPrestigeLevelHUD
            hudLevelToggle.label:SetText("LEVEL: " .. (settings.showPrestigeLevelHUD and "ON" or "OFF"))
            UpdatePrestigeHUD()
        end)
        local hudAttachToggle
        local hudLevelMove = HUDButton(hudCard, "Move level", 238, -102, function()
            CreatePrestigeHUD()
            SetPrestigeHUDMoveMode(PRESTIGE_HUD.level, true)
            if hudAttachToggle then
                hudAttachToggle.label:SetText("Attach level to PlayerFrame: " .. (settings.prestigeLevelAttachToPlayerFrame and "ON" or "OFF"))
            end
            PRESTIGE_HUD.level:Show()
        end)
        local hudLevelLock = HUDButton(hudCard, "Lock level", 238, -138, function()
            SavePrestigeHUDPosition(PRESTIGE_HUD.level, "prestigeLevelX", "prestigeLevelY")
        end)
        local hudLevelFont = CreateFontDropdown(hudCard, 238, -174, 202,
            function() return settings.prestigeLevelFont end,
            function(index)
                settings.prestigeLevelFont = index
                UpdatePrestigeHUD()
            end)
        local hudLevelColor
        hudLevelColor = HUDButton(hudCard, "Text color: next", 238, -210, function()
            settings.prestigeTextColor = (settings.prestigeTextColor or 2) % #XP_COLORS + 1
            hudLevelColor.label:SetText("Text: " .. XP_COLORS[settings.prestigeTextColor].name)
            UpdatePrestigeHUD()
        end)
        local hudLevelSizeMinus = MakeSettingsButton(hudCard, "−", 38, 238, -246, function()
            settings.prestigeLevelScale = math.max(0.65, (settings.prestigeLevelScale or 1) - 0.05)
            UpdatePrestigeHUD()
        end)
        local hudLevelSizePlus = MakeSettingsButton(hudCard, "+", 38, 284, -246, function()
            settings.prestigeLevelScale = math.min(1.8, (settings.prestigeLevelScale or 1) + 0.05)
            UpdatePrestigeHUD()
        end)
        hudAttachToggle = MakeSettingsButton(hudCard,
            "Attach level to PlayerFrame: " .. (settings.prestigeLevelAttachToPlayerFrame and "ON" or "OFF"),
            426, 14, -282, function()
                settings.prestigeLevelAttachToPlayerFrame = not settings.prestigeLevelAttachToPlayerFrame
                hudAttachToggle.label:SetText("Attach level to PlayerFrame: " .. (settings.prestigeLevelAttachToPlayerFrame and "ON" or "OFF"))
                CreatePrestigeHUD()
            end)

        local barWidthLabel = CreateUILabel(hudCard, "", "GameFontHighlightSmall",
            "TOPLEFT", hudCard, "TOPLEFT", 14, -318, UI_COLORS.text)
        local barWidthMinus = MakeSettingsButton(hudCard, "−", 38, 14, -340, function()
            settings.prestigeBarWidth = math.max(220, (settings.prestigeBarWidth or 320) - 20)
            UpdatePrestigeHUD()
            barWidthLabel:SetText("Width: " .. settings.prestigeBarWidth .. " px")
        end)
        local barWidthPlus = MakeSettingsButton(hudCard, "+", 38, 60, -340, function()
            settings.prestigeBarWidth = math.min(600, (settings.prestigeBarWidth or 320) + 20)
            UpdatePrestigeHUD()
            barWidthLabel:SetText("Width: " .. settings.prestigeBarWidth .. " px")
        end)
        local barHeightLabel = CreateUILabel(hudCard, "", "GameFontHighlightSmall",
            "TOPLEFT", hudCard, "TOPLEFT", 238, -318, UI_COLORS.text)
        local barHeightMinus = MakeSettingsButton(hudCard, "−", 38, 238, -340, function()
            settings.prestigeBarHeight = math.max(18, (settings.prestigeBarHeight or 18) - 2)
            UpdatePrestigeHUD()
            barHeightLabel:SetText("Height: " .. settings.prestigeBarHeight .. " px")
        end)
        local barHeightPlus = MakeSettingsButton(hudCard, "+", 38, 284, -340, function()
            settings.prestigeBarHeight = math.min(36, (settings.prestigeBarHeight or 18) + 2)
            UpdatePrestigeHUD()
            barHeightLabel:SetText("Height: " .. settings.prestigeBarHeight .. " px")
        end)

        -- 3. Achievement celebration
        local celebrationCard = CreateSettingsCard(
            "ACHIEVEMENT CELEBRATION",
            "Move the unlock notification and adjust its size.",
            -454, 164
        )
        local positionLabel = CreateUILabel(celebrationCard, "", "GameFontHighlightSmall",
            "TOPLEFT", celebrationCard, "TOPLEFT", 14, -58, UI_COLORS.text)
        local scaleLabel = CreateUILabel(celebrationCard, "", "GameFontHighlightSmall",
            "TOPRIGHT", celebrationCard, "TOPRIGHT", -14, -58, UI_COLORS.text)

        local positionButton = MakeSettingsButton(celebrationCard, "Move notification", 156, 14, -78, function()
            local preview = _G.ForeverPrestigePositionPreview
            if not preview then
                preview = CreateFrame("Frame", nil, UIParent)
                _G.ForeverPrestigePositionPreview = preview
                preview:SetFrameStrata("DIALOG")
                preview:SetSize(360, 92)
                preview:SetClampedToScreen(true)
                preview:SetMovable(true)
                preview:EnableMouse(true)
                preview:RegisterForDrag("LeftButton")

                local bg = preview:CreateTexture(nil, "BACKGROUND")
                bg:SetTexture("Interface\\Buttons\\WHITE8X8")
                bg:SetVertexColor(0.025, 0.022, 0.018, 0.96)
                bg:SetAllPoints(preview)
                local accent = preview:CreateTexture(nil, "BORDER")
                accent:SetTexture("Interface\\Buttons\\WHITE8X8")
                accent:SetVertexColor(0.78, 0.58, 0.24, 1)
                accent:SetPoint("TOPLEFT", preview, "TOPLEFT", 0, 0)
                accent:SetPoint("TOPRIGHT", preview, "TOPRIGHT", 0, 0)
                accent:SetHeight(2)
                local icon = preview:CreateTexture(nil, "ARTWORK")
                icon:SetTexture("Interface\\Icons\\Achievement_Quests_Completed_08")
                icon:SetSize(54, 54)
                icon:SetPoint("LEFT", preview, "LEFT", 14, -2)
                icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                local heading = preview:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                heading:SetPoint("TOPLEFT", icon, "TOPRIGHT", 12, -5)
                heading:SetText("|cffffd34eACHIEVEMENT UNLOCKED!|r")
                local name = preview:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
                name:SetPoint("TOPLEFT", heading, "BOTTOMLEFT", 0, -8)
                name:SetWidth(255)
                name:SetJustifyH("LEFT")
                name:SetText("Drag this window to move it")
                local lock = MakeSettingsButton(preview, "Lock position", 116, 0, 0, function()
                    local x, y = preview:GetCenter()
                    local parentX, parentY = UIParent:GetCenter()
                    if x and y and parentX and parentY then
                        settings.toastX = x - parentX
                        settings.toastY = y - parentY
                    end
                    preview:StopMovingOrSizing()
                    preview:Hide()
                    positionLabel:SetText("Position saved")
                end)
                lock:ClearAllPoints()
                lock:SetPoint("BOTTOMRIGHT", preview, "BOTTOMRIGHT", -10, 8)
                preview:SetScript("OnDragStart", function(self) self:StartMoving() end)
                preview:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
            end
            preview:SetScale(math.max(0.75, math.min(1.5, settings.toastScale or 1)))
            preview:ClearAllPoints()
            preview:SetPoint("CENTER", UIParent, "CENTER", settings.toastX or 0, settings.toastY or 80)
            preview:Show()
            positionLabel:SetText("Drag the preview, then lock it")
        end)
        local celebrationPreview = MakeSettingsButton(celebrationCard, "Preview", 112, 180, -78, function()
            local wasEnabled = settings.showAchievementToast
            settings.showAchievementToast = true
            ShowAchievementCelebration(ACHIEVEMENTS[1])
            settings.showAchievementToast = wasEnabled
        end)
        local smallerButton = MakeSettingsButton(celebrationCard, "−", 34, 310, -78, function()
            settings.toastScale = math.max(0.75, math.floor(((settings.toastScale or 1) - 0.05) * 100 + 0.5) / 100)
            scaleLabel:SetText("Size: " .. math.floor(settings.toastScale * 100) .. "%")
            if _G.ForeverPrestigePositionPreview then _G.ForeverPrestigePositionPreview:SetScale(settings.toastScale) end
        end)
        local largerButton = MakeSettingsButton(celebrationCard, "+", 34, 352, -78, function()
            settings.toastScale = math.min(1.5, math.floor(((settings.toastScale or 1) + 0.05) * 100 + 0.5) / 100)
            scaleLabel:SetText("Size: " .. math.floor(settings.toastScale * 100) .. "%")
            if _G.ForeverPrestigePositionPreview then _G.ForeverPrestigePositionPreview:SetScale(settings.toastScale) end
        end)

        -- 3. Achievement sound
        local soundCard = CreateSettingsCard(
            "ACHIEVEMENT SOUND",
            "Pick a sound, preview it, and set its playback volume.",
            -630, 166
        )
        -- Build the complete list from every numeric SOUNDKIT entry exposed by the client.
        BuildAchievementSoundOptions()

        local soundDropdownButton
        local soundMenu = CreateFrame("Frame", nil, UIParent)
        soundMenu:SetFrameStrata("DIALOG")
        soundMenu:SetFrameLevel(100)
        soundMenu:SetSize(270, 320)
        local soundMenuBG = CreateUITexture(soundMenu, "BACKGROUND", { 0.055, 0.05, 0.045, 0.99 })
        soundMenuBG:SetAllPoints(soundMenu)
        soundMenu:Hide()

        local soundMenuScroll = CreateFrame("ScrollFrame", nil, soundMenu, "UIPanelScrollFrameTemplate")
        soundMenuScroll:SetPoint("TOPLEFT", soundMenu, "TOPLEFT", 8, -8)
        soundMenuScroll:SetPoint("BOTTOMRIGHT", soundMenu, "BOTTOMRIGHT", -28, 8)
        local soundMenuContent = CreateFrame("Frame", nil, soundMenuScroll)
        soundMenuContent:SetSize(224, math.max(1, #ACHIEVEMENT_SOUND_OPTIONS * 30))
        soundMenuScroll:SetScrollChild(soundMenuContent)

        local selectedSoundLabel = settings.achievementSound or "ACHIEVEMENT"
        local soundMenuButtons = {}
        local function RefreshSoundMenuSelection()
            local selected = settings.achievementSound or "ACHIEVEMENT"
            local option = GetAchievementSoundOption(settings)
            soundDropdownButton.label:SetText((option and option.label or selected) .. "  v")
        end

        local function CloseSoundMenu()
            soundMenu:Hide()
        end

        soundDropdownButton = MakeSettingsButton(soundCard, selectedSoundLabel .. "  v", 176, 14, -58, function()
            if soundMenu:IsShown() then
                CloseSoundMenu()
            else
                soundMenu:ClearAllPoints()
                soundMenu:SetPoint("TOPLEFT", soundDropdownButton, "BOTTOMLEFT", 0, -3)
                soundMenu:Show()
            end
        end)

        for index, option in ipairs(ACHIEVEMENT_SOUND_OPTIONS) do
            local soundOption = option
            local itemButton = MakeSettingsButton(soundMenuContent, soundOption.label, 224, 0, -((index - 1) * 30), function()
                settings.achievementSound = soundOption.key
                RefreshSoundMenuSelection()
                CloseSoundMenu()
                PlayAchievementSound(true)
            end)
            itemButton:SetSize(224, 26)
            soundMenuButtons[#soundMenuButtons + 1] = itemButton
        end
        soundMenuContent:SetHeight(math.max(1, #ACHIEVEMENT_SOUND_OPTIONS * 30))
        RefreshSoundMenuSelection()

        local soundPreviewButton = MakeSettingsButton(soundCard, "", 34, 198, -58, function()
            PlayAchievementSound(true)
        end)
        local speakerIcon = soundPreviewButton:CreateTexture(nil, "ARTWORK")
        speakerIcon:SetTexture("Interface\\Common\\VoiceChat-Speaker")
        speakerIcon:SetSize(20, 20)
        speakerIcon:SetPoint("CENTER")
        local soundToggle = MakeSettingsButton(soundCard, "", 198, 270, -58, function()
            settings.playAchievementSound = not settings.playAchievementSound
        end)

        local soundVolumeLabel = CreateUILabel(soundCard,
            "Volume is controlled by WoW sound settings.",
            "GameFontHighlightSmall", "TOPLEFT", soundCard, "TOPLEFT", 14, -102, UI_COLORS.muted)

        -- Close the popup when the settings panel is hidden.
        soundCard:SetScript("OnHide", CloseSoundMenu)

        -- 4. Floating XP
        local xpCard = CreateSettingsCard(
            "FLOATING XP TEXT",
            "Customize the floating reward text shown after gaining Prestige XP.",
            -806, 218
        )
        local xpLiveText = xpCard:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
        xpLiveText:SetPoint("TOPRIGHT", xpCard, "TOPRIGHT", -18, -16)
        xpLiveText:SetText("+100 XP")
        xpLiveText:SetFont((XP_FONTS[settings.xpFont] or XP_FONTS[1]).path, 22, "OUTLINE")
        local initialColor = GetXPColor(settings)
        xpLiveText:SetTextColor(initialColor.r, initialColor.g, initialColor.b)

        local xpFontLabel = CreateUILabel(xpCard, "", "GameFontHighlightSmall",
            "TOPLEFT", xpCard, "TOPLEFT", 14, -62, UI_COLORS.text)
        local xpFontButton = CreateFontDropdown(xpCard, 14, -82, 184,
            function() return settings.xpFont end,
            function(index)
                settings.xpFont = index
                xpLiveText:SetFont(XP_FONTS[index].path, 24, "OUTLINE")
                xpFontLabel:SetText("Font: " .. XP_FONTS[index].name)
            end)

        local xpColorSwatch
        local xpColorLabel = CreateUILabel(xpCard, "Text color", "GameFontHighlightSmall",
            "TOPLEFT", xpCard, "TOPLEFT", 236, -62, UI_COLORS.text)
        local xpColorButton = MakeSettingsButton(xpCard, "Choose color", 184, 236, -82, function()
            local current = GetXPColor(settings)
            local function ApplyColor(r, g, b)
                settings.xpColorR, settings.xpColorG, settings.xpColorB = r, g, b
                xpLiveText:SetTextColor(r, g, b)
                xpColorSwatch:SetVertexColor(r, g, b, 1)
            end
            if ColorPickerFrame then
                if ColorPickerFrame.SetupColorPickerAndShow then
                    ColorPickerFrame:SetupColorPickerAndShow({
                        r = current.r, g = current.g, b = current.b,
                        hasOpacity = false,
                        swatchFunc = function()
                            local r, g, b = ColorPickerFrame:GetColorRGB()
                            ApplyColor(r, g, b)
                        end,
                        cancelFunc = function()
                            local previous = ColorPickerFrame.previousValues
                            if previous then ApplyColor(previous.r or current.r, previous.g or current.g, previous.b or current.b) end
                        end,
                    })
                else
                    ColorPickerFrame.hasOpacity = false
                    ColorPickerFrame.previousValues = { current.r, current.g, current.b }
                    ColorPickerFrame.func = function()
                        local r, g, b = ColorPickerFrame:GetColorRGB()
                        ApplyColor(r, g, b)
                    end
                    ColorPickerFrame.cancelFunc = function(previous)
                        if previous then
                            local r, g, b = previous.r or previous[1], previous.g or previous[2], previous.b or previous[3]
                            if r and g and b then ApplyColor(r, g, b) end
                        end
                    end
                    if ColorPickerFrame.SetColorRGB then ColorPickerFrame:SetColorRGB(current.r, current.g, current.b) end
                    ColorPickerFrame:Show()
                end
            end
        end)
        xpColorSwatch = CreateUITexture(xpColorButton, "ARTWORK", { 0.639, 0.208, 0.933, 1 })
        xpColorSwatch:SetSize(18, 18)
        xpColorSwatch:SetPoint("RIGHT", xpColorButton, "RIGHT", -8, 0)
        xpColorSwatch:SetVertexColor(initialColor.r, initialColor.g, initialColor.b, 1)

        local xpDirectionLabel = CreateUILabel(xpCard, "", "GameFontHighlightSmall",
            "TOPLEFT", xpCard, "TOPLEFT", 14, -130, UI_COLORS.text)
        local xpDirectionButton = MakeSettingsButton(xpCard, "Switch direction", 184, 14, -150, function()
            settings.xpDirection = settings.xpDirection == "UP" and "DOWN" or "UP"
            xpDirectionLabel:SetText("Scroll: " .. (settings.xpDirection == "UP" and "Up" or "Down"))
        end)
        local xpDurationLabel = CreateUILabel(xpCard, "", "GameFontHighlightSmall",
            "TOPLEFT", xpCard, "TOPLEFT", 236, -130, UI_COLORS.text)
        local xpDurationMinus = MakeSettingsButton(xpCard, "−", 38, 236, -150, function()
            settings.xpDuration = math.max(1, (settings.xpDuration or 3) - 1)
            xpDurationLabel:SetText("Visible: " .. settings.xpDuration .. " sec")
        end)
        local xpDurationPlus = MakeSettingsButton(xpCard, "+", 38, 282, -150, function()
            settings.xpDuration = math.min(10, (settings.xpDuration or 3) + 1)
            xpDurationLabel:SetText("Visible: " .. settings.xpDuration .. " sec")
        end)
        local xpPreviewButton = MakeSettingsButton(xpCard, "Preview XP notification", 184, 14, -184, function()
            -- Preview must work even when normal floating XP notifications are disabled.
            local wasEnabled = settings.showFloatingXP
            settings.showFloatingXP = true
            ShowFloatingPrestigeXP(100, "Defias Pillager")
            settings.showFloatingXP = wasEnabled
        end)
        local xpStackModeLabel = CreateUILabel(xpCard, "", "GameFontHighlightSmall",
            "TOPLEFT", xpCard, "TOPLEFT", 236, -164, UI_COLORS.text)
        local xpStackModeButton = MakeSettingsButton(xpCard, "Switch layout", 184, 236, -184, function()
            settings.xpStackMode = settings.xpStackMode == "STACK" and "OVERLAP" or "STACK"
            xpStackModeLabel:SetText("Layout: " .. (settings.xpStackMode == "STACK" and "No overlap" or "Original overlap"))

            hudBarToggle.label:SetText("XP BAR: " .. (settings.showPrestigeXPBar and "ON" or "OFF"))
            hudLevelToggle.label:SetText("LEVEL: " .. (settings.showPrestigeLevelHUD and "ON" or "OFF"))
            hudBarFont.RefreshFontLabel()
            hudLevelFont.RefreshFontLabel()
            xpFontButton.RefreshFontLabel()
            hudBarColor.label:SetText("Bar: " .. (XP_COLORS[settings.prestigeBarColor] or XP_COLORS[2]).name)
            hudLevelColor.label:SetText("Text: " .. (XP_COLORS[settings.prestigeTextColor] or XP_COLORS[2]).name)
            UpdatePrestigeHUD()
        end)

        local function RefreshSettingsLabels()
            achievementToggle.label:SetText("Achievement toast: " .. (settings.showAchievementToast and "ON" or "OFF"))
            xpToggle.label:SetText("Floating XP: " .. (settings.showFloatingXP and "ON" or "OFF"))
            hudBarToggle.label:SetText("XP BAR: " .. (settings.showPrestigeXPBar and "ON" or "OFF"))
            hudLevelToggle.label:SetText("LEVEL: " .. (settings.showPrestigeLevelHUD and "ON" or "OFF"))
            hudBarColor.label:SetText("Bar: " .. (XP_COLORS[settings.prestigeBarColor] or XP_COLORS[2]).name)
            hudLevelColor.label:SetText("Text: " .. (XP_COLORS[settings.prestigeTextColor] or XP_COLORS[2]).name)
            hudBarFont.RefreshFontLabel()
            hudLevelFont.RefreshFontLabel()
            xpFontButton.RefreshFontLabel()
            soundToggle.label:SetText("Achievement sound: " .. (settings.playAchievementSound and "ON" or "OFF"))
            soundVolumeLabel:SetText("Volume is controlled by WoW sound settings.")
            barWidthLabel:SetText("Width: " .. settings.prestigeBarWidth .. " px")
            barHeightLabel:SetText("Height: " .. settings.prestigeBarHeight .. " px")
            positionLabel:SetText((settings.toastX ~= nil and settings.toastY ~= nil) and "Position saved" or "Position: default")
            scaleLabel:SetText("Size: " .. math.floor((settings.toastScale or 1) * 100) .. "%")
            xpFontLabel:SetText("Font: " .. (XP_FONTS[settings.xpFont] or XP_FONTS[1]).name)
            xpDirectionLabel:SetText("Direction: " .. (settings.xpDirection == "UP" and "Up" or "Down"))
            xpDurationLabel:SetText("Duration: " .. settings.xpDuration .. " sec")
            xpStackModeLabel:SetText("Layout: " .. (settings.xpStackMode == "STACK" and "No overlap" or "Original overlap"))
            local color = GetXPColor(settings)
            xpColorSwatch:SetVertexColor(color.r, color.g, color.b, 1)
            xpLiveText:SetTextColor(color.r, color.g, color.b)
        end

        achievementToggle:SetScript("OnClick", function()
            settings.showAchievementToast = not settings.showAchievementToast
            RefreshSettingsLabels()
        end)
        xpToggle:SetScript("OnClick", function()
            settings.showFloatingXP = not settings.showFloatingXP
            RefreshSettingsLabels()
        end)
        soundToggle:SetScript("OnClick", function()
            settings.playAchievementSound = not settings.playAchievementSound
            RefreshSettingsLabels()
        end)
        RefreshSettingsLabels()

        -- ElvUI-inspired category navigation: compact categories above a
        -- focused settings canvas instead of one endless wall of options.
        local settingsCategories = {
            { key = "general", label = "GENERAL", cards = { notificationCard, celebrationCard, soundCard } },
            { key = "hud", label = "PRESTIGE HUD", cards = { hudCard } },
            { key = "floating", label = "FLOATING XP", cards = { xpCard } },
        }
        local activeSettingsCategory = "general"
        local settingsCategoryButtons = {}
        local function ShowSettingsCategory(key)
            activeSettingsCategory = key
            local category
            for _, item in ipairs(settingsCategories) do
                if item.key == key then category = item end
            end
            if not category then return end
            local y = -6
            local totalHeight = 12
            for _, item in ipairs(settingsCategories) do
                for _, card in ipairs(item.cards) do
                    if item.key == key then
                        card:ClearAllPoints()
                        card:SetPoint("TOPLEFT", settingsContent, "TOPLEFT", 4, y)
                        card:SetPoint("TOPRIGHT", settingsContent, "TOPRIGHT", -4, y)
                        card:Show()
                        y = y - card:GetHeight() - 12
                        totalHeight = totalHeight + card:GetHeight() + 12
                    else
                        card:Hide()
                    end
                end
            end
            settingsContent:SetHeight(math.max(100, totalHeight))
            settingsScroll:SetVerticalScroll(0)
            for buttonKey, button in pairs(settingsCategoryButtons) do
                if button then
                    button.selected = buttonKey == key
                    if button.selected then
                        button.background:SetVertexColor(0.28, 0.20, 0.10, 1)
                        button.label:SetTextColor(UI_COLORS.gold[1], UI_COLORS.gold[2], UI_COLORS.gold[3])
                    else
                        button.background:SetVertexColor(0.12, 0.105, 0.088, 1)
                        button.label:SetTextColor(UI_COLORS.muted[1], UI_COLORS.muted[2], UI_COLORS.muted[3])
                    end
                end
            end
        end
        local categoryX = 0
        for _, item in ipairs(settingsCategories) do
            local categoryKey = item.key
            local button = CreateUIButton(settingsPage, item.label, 145, 28,
                "TOPLEFT", settingsPage, "TOPLEFT", categoryX, -2,
                function() ShowSettingsCategory(categoryKey) end, true)
            settingsCategoryButtons[categoryKey] = button
            categoryX = categoryX + 151
        end
        ShowSettingsCategory("general")
        CreatePrestigeHUD()
        -- OVERVIEW PAGE
        local overview = pages.overview
        CreateUILabel(overview, "YOUR PRESTIGE", "GameFontHighlightSmall", "TOP", overview, "TOP", 0, -5, UI_COLORS.muted)
        local levelText = CreateUILabel(overview, "0", "GameFontNormalHuge", "TOP", overview, "TOP", 0, -28, UI_COLORS.gold)
        local xpText = CreateUILabel(overview, "0 / 0 XP", "GameFontHighlight", "TOPLEFT", overview, "TOPLEFT", 4, -91, UI_COLORS.text)
        local progressText = CreateUILabel(overview, "0%", "GameFontHighlight", "TOPRIGHT", overview, "TOPRIGHT", -4, -91, UI_COLORS.gold)

        local xpBar = CreateFrame("StatusBar", nil, overview)
        xpBar:SetPoint("TOPLEFT", overview, "TOPLEFT", 4, -113)
        xpBar:SetSize(418, 18)
        xpBar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
        xpBar:SetStatusBarColor(0.78, 0.54, 0.18, 1)
        xpBar:SetMinMaxValues(0, 1)
        xpBar:SetValue(0)
        local xpBarBG = CreateUITexture(xpBar, "BACKGROUND", { 0.13, 0.12, 0.10, 1 })
        xpBarBG:SetAllPoints(xpBar)

        CreateUILabel(overview, "CHARACTER PROGRESS", "GameFontNormal", "TOPLEFT", overview, "TOPLEFT", 4, -151, UI_COLORS.gold)
        local questCard = CreateStatCard(overview, "QUESTS COMPLETED", "0", 4, -174, 130)
        local killCard = CreateStatCard(overview, "ENEMIES DEFEATED", "0", 144, -174, 130)
        local achievementCard = CreateStatCard(overview, "ACHIEVEMENTS", "0 / 0", 284, -174, 130)
        CreateUILabel(overview, "Keep exploring. Every quest, kill and milestone moves your legacy forward.", "GameFontHighlightSmall", "BOTTOM", overview, "BOTTOM", 0, 5, UI_COLORS.muted)

        -- ACHIEVEMENTS PAGE
        local achievementPage = pages.achievements
        local achievementFilter = "All"
        local achievementPageNumber = 1
        local achievementRows = {}

        CreateUILabel(achievementPage, "MILESTONES & FEATS", "GameFontNormal", "TOPLEFT", achievementPage, "TOPLEFT", 2, -2, UI_COLORS.gold)
        local achievementCount = CreateUILabel(achievementPage, "", "GameFontHighlightSmall", "TOPRIGHT", achievementPage, "TOPRIGHT", -2, -3, UI_COLORS.muted)

        local filterButtons = {}
        local function SetAchievementFilter(filter)
            achievementFilter = filter
            achievementPageNumber = 1
            for key, button in pairs(filterButtons) do
                SetTabSelected(button, key == filter)
            end
            if prestigeUI and prestigeUI.RefreshAchievements then
                prestigeUI.RefreshAchievements()
            end
        end

        filterButtons.All = CreateUIButton(achievementPage, "ALL", 58, 25, "TOPLEFT", achievementPage, "TOPLEFT", 2, -27, function() SetAchievementFilter("All") end, true)
        filterButtons.Questing = CreateUIButton(achievementPage, "QUESTING", 82, 25, "LEFT", filterButtons.All, "RIGHT", 4, 0, function() SetAchievementFilter("Questing") end, true)
        filterButtons.Prestige = CreateUIButton(achievementPage, "PRESTIGE", 82, 25, "LEFT", filterButtons.Questing, "RIGHT", 4, 0, function() SetAchievementFilter("Prestige") end, true)
        filterButtons.Combat = CreateUIButton(achievementPage, "COMBAT", 72, 25, "LEFT", filterButtons.Prestige, "RIGHT", 4, 0, function() SetAchievementFilter("Combat") end, true)

        filterButtons.Dungeons = CreateUIButton(achievementPage, "DUNGEONS", 88, 25, "TOPLEFT", achievementPage, "TOPLEFT", 2, -55, function() SetAchievementFilter("Dungeons & Raids") end, true)
        filterButtons.Exploration = CreateUIButton(achievementPage, "EXPLORE", 78, 25, "LEFT", filterButtons.Dungeons, "RIGHT", 4, 0, function() SetAchievementFilter("Exploration") end, true)
        filterButtons.Legacy = CreateUIButton(achievementPage, "LEGACY", 72, 25, "LEFT", filterButtons.Exploration, "RIGHT", 4, 0, function() SetAchievementFilter("Legacy") end, true)

        for i = 1, 16 do
            local row = CreateFrame("Frame", nil, achievementPage)
            row:SetSize(418, 44)
            row:SetPoint("TOPLEFT", achievementPage, "TOPLEFT", 2, -88 - ((i - 1) * 48))
            row.bg = CreateUITexture(row, "BACKGROUND", i % 2 == 0 and UI_COLORS.rowAlt or UI_COLORS.row)
            row.bg:SetAllPoints(row)
            row.icon = row:CreateTexture(nil, "ARTWORK")
            row.icon:SetSize(34, 34)
            row.icon:SetPoint("LEFT", row, "LEFT", 6, 0)
            row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            row.name = CreateUILabel(row, "", "GameFontHighlight", "TOPLEFT", row, "TOPLEFT", 48, -7, UI_COLORS.text)
            row.name:SetWidth(245)
            row.name:SetJustifyH("LEFT")
            row.description = CreateUILabel(row, "", "GameFontHighlightSmall", "BOTTOMLEFT", row, "BOTTOMLEFT", 48, 7, UI_COLORS.muted)
            row.description:SetWidth(245)
            row.description:SetJustifyH("LEFT")
            row.progress = CreateUILabel(row, "", "GameFontHighlightSmall", "RIGHT", row, "RIGHT", -10, 0, UI_COLORS.gold)
            achievementRows[i] = row
        end

        local achievementPageLabel = CreateUILabel(achievementPage, "Page 1", "GameFontHighlightSmall", "BOTTOM", achievementPage, "BOTTOM", 0, 7, UI_COLORS.muted)
        local achievementPrev = CreateUIButton(achievementPage, "‹", 30, 23, "BOTTOMLEFT", achievementPage, "BOTTOMLEFT", 2, 4, function()
            achievementPageNumber = math.max(1, achievementPageNumber - 1)
            if prestigeUI and prestigeUI.RefreshAchievements then prestigeUI.RefreshAchievements() end
        end)
        local achievementNext = CreateUIButton(achievementPage, "›", 30, 23, "BOTTOMRIGHT", achievementPage, "BOTTOMRIGHT", -2, 4, function()
            achievementPageNumber = achievementPageNumber + 1
            if prestigeUI and prestigeUI.RefreshAchievements then prestigeUI.RefreshAchievements() end
        end)

        -- XP HISTORY PAGE
        local historyPage = pages.history
        CreateUILabel(historyPage, "RECENT XP ACTIVITY", "GameFontNormal", "TOPLEFT", historyPage, "TOPLEFT", 2, -2, UI_COLORS.gold)
        local historyRows = {}
        for i = 1, 8 do
            local row = CreateFrame("Frame", nil, historyPage)
            row:SetSize(418, 29)
            row:SetPoint("TOPLEFT", historyPage, "TOPLEFT", 2, -30 - ((i - 1) * 32))
            row.bg = CreateUITexture(row, "BACKGROUND", i % 2 == 0 and UI_COLORS.rowAlt or UI_COLORS.row)
            row.bg:SetAllPoints(row)
            row.source = CreateUILabel(row, "", "GameFontHighlight", "LEFT", row, "LEFT", 9, 0, UI_COLORS.text)
            row.amount = CreateUILabel(row, "", "GameFontHighlight", "RIGHT", row, "RIGHT", -9, 0, UI_COLORS.green)
            historyRows[i] = row
        end
        local historyEmpty = CreateUILabel(historyPage, "No Prestige XP earned yet.", "GameFontHighlight", "CENTER", historyPage, "CENTER", 0, 0, UI_COLORS.muted)

        -- STATISTICS PAGE
        local statistics = pages.statistics
        CreateUILabel(statistics, "YOUR ADVENTURING RECORD", "GameFontNormal", "TOPLEFT", statistics, "TOPLEFT", 2, -2, UI_COLORS.gold)
        local statQuests = CreateStatCard(statistics, "UNIQUE QUESTS", "0", 2, -34, 202)
        local statKills = CreateStatCard(statistics, "TOTAL KILLS", "0", 214, -34, 202)
        local statNormal = CreateStatCard(statistics, "NORMAL KILLS", "0", 2, -114, 202)
        local statElite = CreateStatCard(statistics, "ELITE KILLS", "0", 214, -114, 202)
        local statRare = CreateStatCard(statistics, "RARE KILLS", "0", 2, -194, 202)
        local statRareElite = CreateStatCard(statistics, "RARE ELITE KILLS", "0", 214, -194, 202)
        local statBoss = CreateStatCard(statistics, "WORLD BOSS KILLS", "0", 2, -274, 414)

        prestigeUI = {
            frame = frame,
            pages = pages,
            resizeGrip = resizeGrip,
            overview = overview,
            xpBar = xpBar,
            historyPage = historyPage,
            statisticsPage = statistics,
            levelText = levelText,
            xpText = xpText,
            progressText = progressText,
            xpBar = xpBar,
            questCard = questCard,
            killCard = killCard,
            achievementCard = achievementCard,
            achievementCount = achievementCount,
            achievementRows = achievementRows,
            achievementPageLabel = achievementPageLabel,
            achievementPrev = achievementPrev,
            achievementNext = achievementNext,
            achievementFilter = function() return achievementFilter end,
            achievementPageNumber = function() return achievementPageNumber end,
            historyRows = historyRows,
            historyEmpty = historyEmpty,
            statQuests = statQuests,
            statKills = statKills,
            statNormal = statNormal,
            statElite = statElite,
            statRare = statRare,
            statRareElite = statRareElite,
            statBoss = statBoss,
            ShowTab = ShowTab,
        }

        prestigeUI.RefreshAchievements = function()
            local profile = ForeverPrestigeDB
            local filtered = {}
            local filter = achievementFilter
            for _, achievement in ipairs(ACHIEVEMENTS) do
                if filter == "All" or achievement.category == filter then
                    table.insert(filtered, achievement)
                end
            end

            local visibleRows = math.max(1, math.min(#achievementRows, math.floor((achievementPage:GetHeight() - 126) / 48)))
            local totalPages = math.max(1, math.ceil(#filtered / visibleRows))
            achievementPageNumber = math.min(achievementPageNumber, totalPages)
            local first = (achievementPageNumber - 1) * visibleRows + 1

            local unlocked = 0
            for _, achievement in ipairs(filtered) do
                if profile.achievements[achievement.id] then unlocked = unlocked + 1 end
            end
            achievementCount:SetText(unlocked .. " / " .. #filtered .. " completed")

            for i, row in ipairs(achievementRows) do
                local achievement = i <= visibleRows and filtered[first + i - 1] or nil
                if achievement then
                    local progress = GetAchievementProgress(profile, achievement)
                    local done = profile.achievements[achievement.id]
                    local achievementIcon = achievement.icon
                    if type(achievementIcon) == "string" and achievementIcon == "" then
                        achievementIcon = nil
                    end
                    -- Achievement artwork is not consistently available in the Forever client.
                    -- Category fallbacks use classic inventory/ability textures with valid Lua paths.
                    local categoryIcons = {
                        Questing = "Interface\\Icons\\INV_Misc_Note_01",
                        Prestige = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
                        Combat = "Interface\\Icons\\Ability_MeleeDamage",
                        Exploration = "Interface\\Icons\\INV_Misc_Map_01",
                        Legacy = "Interface\\Icons\\INV_Misc_Book_09",
                        ["Dungeons & Raids"] = "Interface\\Icons\\INV_Misc_Key_03",
                    }
                    if type(achievementIcon) == "string"
                        and achievementIcon:find("Interface\\Icons\\Achievement_", 1, true) then
                        achievementIcon = nil
                    end
                    row.icon:SetTexture(achievementIcon or categoryIcons[achievement.category]
                        or "Interface\\Icons\\INV_Misc_Note_01")
                    row.name:SetText((done and "|cff70d080✓|r " or "") .. achievement.name)
                    row.description:SetText(achievement.description)
                    if done then
                        row.progress:SetText("COMPLETE")
                        SetRegionColor(row.progress, UI_COLORS.green)
                    else
                        row.progress:SetText(FormatNumber(math.min(progress, achievement.target)) .. " / " .. FormatNumber(achievement.target))
                        SetRegionColor(row.progress, UI_COLORS.gold)
                    end
                    row:Show()
                else
                    row:Hide()
                end
            end

            achievementPageLabel:SetText("Page " .. achievementPageNumber .. " / " .. totalPages)
            if achievementPageNumber <= 1 then achievementPrev:Disable() else achievementPrev:Enable() end
            if achievementPageNumber >= totalPages then achievementNext:Disable() else achievementNext:Enable() end
        end

        -- Responsive layout: pages are anchored to the window and their
        -- contents are resized/repositioned when the user changes its size.
        local function UpdateResponsiveLayout()
            local overviewWidth = overview:GetWidth()
            local overviewCardWidth = math.max(130, (overviewWidth - 20) / 3)
            local overviewCards = { questCard, killCard, achievementCard }
            for i, value in ipairs(overviewCards) do
                local card = value.ownerFrame
                card:SetWidth(overviewCardWidth)
                card:ClearAllPoints()
                card:SetPoint("TOPLEFT", overview, "TOPLEFT",
                    4 + (i - 1) * (overviewCardWidth + 6), -174)
            end
            xpBar:SetWidth(math.max(418, overviewWidth - 8))

            local statsWidth = statistics:GetWidth()
            local statsCardWidth = math.max(202, (statsWidth - 14) / 2)
            local statsCards = {
                { statQuests, 2, -34 },
                { statKills, 2 + statsCardWidth + 10, -34 },
                { statNormal, 2, -114 },
                { statElite, 2 + statsCardWidth + 10, -114 },
                { statRare, 2, -194 },
                { statRareElite, 2 + statsCardWidth + 10, -194 },
            }
            for _, item in ipairs(statsCards) do
                local card = item[1].ownerFrame
                card:SetWidth(statsCardWidth)
                card:ClearAllPoints()
                card:SetPoint("TOPLEFT", statistics, "TOPLEFT", item[2], item[3])
            end
            statBoss.ownerFrame:SetWidth(math.max(414, statsWidth - 4))
            statBoss.ownerFrame:ClearAllPoints()
            statBoss.ownerFrame:SetPoint("TOPLEFT", statistics, "TOPLEFT", 2, -274)

            local achievementWidth = math.max(418, achievementPage:GetWidth() - 4)
            local visibleRows = math.max(1, math.min(#achievementRows, math.floor((achievementPage:GetHeight() - 126) / 48)))
            for index, row in ipairs(achievementRows) do
                row:ClearAllPoints()
                row:SetPoint("TOPLEFT", achievementPage, "TOPLEFT", 2, -88 - ((index - 1) * 48))
                row:SetWidth(achievementWidth)
                row.name:SetWidth(achievementWidth - 185)
                row.description:SetWidth(achievementWidth - 185)
                if index > visibleRows then row:Hide() end
            end

            local historyWidth = math.max(418, historyPage:GetWidth() - 4)
            for _, row in ipairs(historyRows) do
                row:SetWidth(historyWidth)
            end
            if prestigeUI and prestigeUI.RefreshAchievements then
                prestigeUI.RefreshAchievements()
            end
        end

        local applyingSizeLimits = false
        frame:SetScript("OnSizeChanged", function(self, width, height)
            if applyingSizeLimits then return end
            local limitedWidth = math.max(520, math.min(1100, width))
            local limitedHeight = math.max(520, math.min(900, height))
            if limitedWidth ~= width or limitedHeight ~= height then
                applyingSizeLimits = true
                self:SetSize(limitedWidth, limitedHeight)
                applyingSizeLimits = false
            end
            if prestigeUI and prestigeUI.frame == frame then
                UpdateResponsiveLayout()
            end
        end)
        UpdateResponsiveLayout()

        ShowTab("overview")
    end

    RefreshPrestigeUI()
    prestigeUI.frame:Show()
end

RefreshPrestigeUI = function()
    if not prestigeUI then return end

    local profile = ForeverPrestigeDB
    InitializeProfile(profile)

    local required = GetRequiredXP(profile.prestigeLevel + 1)
    local currentXP = tonumber(profile.currentXP) or 0
    local progress = math.min(currentXP / math.max(required, 1), 1)
    local unlocked = 0

    for _, achievement in ipairs(ACHIEVEMENTS) do
        if profile.achievements[achievement.id] then unlocked = unlocked + 1 end
    end

    prestigeUI.levelText:SetText(FormatNumber(profile.prestigeLevel))
    prestigeUI.xpText:SetText(FormatNumber(currentXP) .. " / " .. FormatNumber(required) .. " XP")
    prestigeUI.progressText:SetText(math.floor(progress * 100) .. "%")
    prestigeUI.xpBar:SetMinMaxValues(0, math.max(required, 1))
    prestigeUI.xpBar:SetValue(math.min(currentXP, required))

    prestigeUI.questCard:SetText(FormatNumber(profile.completedQuests))
    prestigeUI.killCard:SetText(FormatNumber(profile.stats.kills or 0))
    prestigeUI.achievementCard:SetText(unlocked .. " / " .. #ACHIEVEMENTS)

    prestigeUI.statQuests:SetText(FormatNumber(profile.completedQuests))
    prestigeUI.statKills:SetText(FormatNumber(profile.stats.kills or 0))
    prestigeUI.statNormal:SetText(FormatNumber(profile.stats.normalKills or 0))
    prestigeUI.statElite:SetText(FormatNumber(profile.stats.eliteKills or 0))
    prestigeUI.statRare:SetText(FormatNumber(profile.stats.rareKills or 0))
    prestigeUI.statRareElite:SetText(FormatNumber(profile.stats.rareEliteKills or 0))
    prestigeUI.statBoss:SetText(FormatNumber(profile.stats.worldBossKills or 0))

    for i, row in ipairs(prestigeUI.historyRows) do
        local entry = profile.history[i]
        if entry then
            local sourceText = entry.source or "Unknown"
            if entry.targetName and entry.targetName ~= "" then
                sourceText = sourceText .. " |cffd4a84b— " .. entry.targetName .. "|r"
            end
            row.source:SetText(sourceText .. "  |cff777777· " .. (entry.time or "") .. "|r")
            row.amount:SetText("+" .. FormatNumber(entry.amount) .. " XP")
            row:Show()
        else
            row:Hide()
        end
    end
    if #profile.history == 0 then
        prestigeUI.historyEmpty:Show()
    else
        prestigeUI.historyEmpty:Hide()
    end

    prestigeUI.RefreshAchievements()
    UpdatePrestigeHUD()
end

-- =========================================================
-- FUTURE ACTIVITY TRACKING
-- =========================================================

local function IncrementStat(profile, stat, amount)
    amount = amount or 1

    if not profile.stats[stat] then
        profile.stats[stat] = 0
    end

    profile.stats[stat] = profile.stats[stat] + amount
    CheckAchievements(profile)
    if profile == ForeverPrestigeDB and RefreshPrestigeUI then
        RefreshPrestigeUI()
    end
end

-- =========================================================
-- SLASH COMMANDS
-- =========================================================

SLASH_FOREVERPRESTIGE1 = "/prestige"

SlashCmdList["FOREVERPRESTIGE"] = function(message)
    message = tostring(message or "")
    message = message:match("^%s*(.-)%s*$") or ""

    local command, argument = message:match("^(%S+)%s*(.*)$")

    command = string.lower(command or "")
    argument = argument or ""

    if command == "" then
        Print("Commands:")
        Print("/prestige ui")
        Print("/prestige status")
        Print("/prestige achievements")
        Print("/prestige history")
        Print("/prestige add 100")
        Print("/prestige test status")
        Print("/prestige test kill normal|elite|rare|rareelite|worldboss")
        Print("/prestige debug kills")
        return
    end

    if command == "ui" then
        local success, errorMessage = pcall(OpenPrestigeUI)

        if not success then
            Print("UI error: " .. tostring(errorMessage))
        end

    elseif command == "status" then
        ShowStatus(ForeverPrestigeDB, "REAL CHARACTER")

    elseif command == "achievements" then
        ShowAchievements(ForeverPrestigeDB)

    elseif command == "history" then
        ShowHistory(ForeverPrestigeDB)

    elseif command == "debug" then
        local debugCommand = string.lower(argument or "")
        if debugCommand == "kills" then
            local d = KILL_EVENT_DIAGNOSTICS
            Print("----- KILL EVENT DIAGNOSTICS -----")
            Print("PARTY_KILL events: " .. d.partyKillEvents)
            Print("UNIT_DIED events: " .. d.unitDiedEvents)
            Print("XP kills credited: " .. d.creditedKills)
            Print("Duplicate events: " .. d.duplicateKills)
            Print("Hidden GUID payloads: " .. d.hiddenGUIDs)
            Print("Invalid GUID payloads: " .. d.invalidGUIDs)
            Print("Ignored player deaths: " .. d.ignoredPlayerDeaths)
            Print("Ignored outside grouped instances: " .. d.ignoredOutsideGroupInstance)
            Print("Ignored trivial mobs: " .. d.ignoredTrivial)
            Print("Anonymous kills credited: " .. d.anonymousCreditedKills)
            Print("Ignored while group member dead: " .. d.ignoredWhileGroupMemberDead)
            Print("Ignored unknown group state: " .. d.ignoredUnknownGroupState)
            Print("PLAYER_TARGET_DIED events: " .. d.targetDiedEvents)
            Print("UNIT_FLAGS events: " .. d.unitFlagsEvents)
            Print("Nameplate flag kills credited: " .. d.nameplateFlagKills)
            Print("Addon initialized: " .. tostring(addonInitialized))
            Print("PARTY_KILL registered: " .. tostring(eventFrame:IsEventRegistered("PARTY_KILL")))
            Print("UNIT_DIED registered: " .. tostring(eventFrame:IsEventRegistered("UNIT_DIED")))
            Print("----- NAMEPLATE DIAGNOSTICS -----")
            Print("Nameplate scans: " .. NAMEPLATE_DIAGNOSTICS.scans)
            Print("Dead nameplates found: " .. NAMEPLATE_DIAGNOSTICS.deadPlatesFound)
            Print("Kills classified by nameplate: " .. NAMEPLATE_DIAGNOSTICS.classifiedKills)
            Print("Nameplate scan misses: " .. NAMEPLATE_DIAGNOSTICS.scanMisses)
            Print("Boss flags detected: " .. NAMEPLATE_DIAGNOSTICS.bossFlagsDetected)
            Print("Known boss names matched: " .. NAMEPLATE_DIAGNOSTICS.bossNameMatches)
            local c = NAMEPLATE_DIAGNOSTICS.byClass
            Print("Nameplate classes N/E/R/RE/B: " .. c.normal .. "/" .. c.elite .. "/" .. c.rare .. "/" .. c.rareelite .. "/" .. c.worldboss)
        else
            Print("Usage: /prestige debug kills")
        end

    elseif command == "add" then
        if UnitLevel("player") < 60 then
            Print("You must be level 60.")
            return
        end

        local amount = tonumber(argument)

        if not amount or amount <= 0 then
            Print("Usage: /prestige add 100")
            return
        end

        AddXPToProfile(ForeverPrestigeDB, amount, "Manual")

    elseif command == "test" then
        local testCommand, testArgument =
            argument:match("^(%S+)%s*(.*)$")

        testCommand = string.lower(testCommand or "")
        testArgument = testArgument or ""

        local profile = ForeverPrestigeDB.test

        if testCommand == "status" then
            ShowStatus(profile, "TEST PROFILE")

        elseif testCommand == "add" then
            local amount = tonumber(testArgument)

            if not amount or amount <= 0 then
                Print("Usage: /prestige test add 1000")
                return
            end

            AddXPToProfile(profile, amount, "Test")

        elseif testCommand == "quest" then
            profile.testQuestCounter =
                profile.testQuestCounter + 1

            RegisterQuest(
                profile,
                "TEST_" .. profile.testQuestCounter
            )

            Print("Test quest completed.")

        elseif testCommand == "kill" then
            RegisterTestKill(profile, testArgument)

        elseif testCommand == "achievements" then
            ShowAchievements(profile)

        elseif testCommand == "history" then
            ShowHistory(profile)

        elseif testCommand == "reset" then
            ForeverPrestigeDB.test = {}
            InitializeProfile(ForeverPrestigeDB.test)
            Print("Test profile reset.")

        else
            Print("Unknown test command.")
        end

    else
        Print("Unknown command: " .. command)
    end
end

-- =========================================================
-- EVENT HANDLING
-- =========================================================

-- =========================================================
-- PRESTIGE LEVEL TOOLTIP SHARING
-- =========================================================

local PRESTIGE_COMM_PREFIX = "ForeverPrestige"
local PRESTIGE_PEERS = {}
local PRESTIGE_REQUESTS = {}

local function NormalizePlayerKey(name, realm)
    if not name or name == "" then return nil end
    local fullName = tostring(name)
    if realm and realm ~= "" then fullName = fullName .. "-" .. tostring(realm) end
    return string.lower(fullName)
end

local function GetUnitPlayerKey(unit)
    if not UnitName then return nil end
    local name, realm = UnitName(unit)
    return NormalizePlayerKey(name, realm)
end

local function PlayerKeysMatch(first, second)
    if not first or not second then return false end
    first = string.lower(first)
    second = string.lower(second)
    if first == second then return true end
    local firstShort = first:match("^([^-]+)")
    local secondShort = second:match("^([^-]+)")
    return firstShort == secondShort and (not first:find("-", 1, true) or not second:find("-", 1, true))
end

local function SendPrestigeAddonMessage(message, target)
    if C_ChatInfo and type(C_ChatInfo.SendAddonMessage) == "function" then
        C_ChatInfo.SendAddonMessage(PRESTIGE_COMM_PREFIX, message, "WHISPER", target)
    elseif type(SendAddonMessage) == "function" then
        SendAddonMessage(PRESTIGE_COMM_PREFIX, message, "WHISPER", target)
    end
end

local function RequestPeerPrestige(unit, key)
    if not key or not UnitName then return end
    local now = GetTime and GetTime() or 0
    local lastRequest = PRESTIGE_REQUESTS[key] or 0
    if lastRequest > 0 and now - lastRequest < 15 then return end
    PRESTIGE_REQUESTS[key] = now
    local name, realm = UnitName(unit)
    local target = name
    if realm and realm ~= "" then target = name .. "-" .. realm end
    if target and target ~= "" then
        SendPrestigeAddonMessage("Q", target)
    end
end

local function AddPrestigeLevelToTooltip(tooltip, unit)
    if not tooltip or not unit or not UnitExists(unit) or not UnitIsPlayer(unit) then return end
    local key = GetUnitPlayerKey(unit)
    if not key or tooltip.__foreverPrestigeUnit == key then return end
    tooltip.__foreverPrestigeUnit = key
    if UnitIsUnit and UnitIsUnit(unit, "player") then
        tooltip:AddLine("Prestige Level: |cffffd36b" .. FormatNumber(ForeverPrestigeDB.prestigeLevel or 0) .. "|r")
    else
        local peer = PRESTIGE_PEERS[key]
        if not peer then
            for peerKey, peerData in pairs(PRESTIGE_PEERS) do
                if PlayerKeysMatch(peerKey, key) then peer = peerData break end
            end
        end
        if peer then
            tooltip:AddLine("Prestige Level: |cffffd36b" .. FormatNumber(peer.level) .. "|r")
        else
            tooltip:AddLine("Prestige Level: |cff888888waiting for addon data...|r")
            RequestPeerPrestige(unit, key)
        end
    end
    tooltip:Show()
end

local function RefreshPrestigeTooltipForSender(sender)
    if not GameTooltip or not GameTooltip:IsShown() or not GameTooltip.GetUnit then return end
    local _, unit = GameTooltip:GetUnit()
    if unit and UnitExists(unit) and UnitIsPlayer(unit) then
        local key = GetUnitPlayerKey(unit)
        if PlayerKeysMatch(key, sender) then
            GameTooltip:SetUnit(unit)
        end
    end
end

local function InstallPrestigeTooltipSharing()
    local register = C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix or RegisterAddonMessagePrefix
    if type(register) == "function" then pcall(register, PRESTIGE_COMM_PREFIX) end

    if GameTooltip then
        local function QueuePrestigeTooltipUpdate(tooltip, unit)
            local function apply()
                if not tooltip or not tooltip.IsShown or not tooltip:IsShown() then return end
                if not unit and tooltip.GetUnit then
                    local _, currentUnit = tooltip:GetUnit()
                    unit = currentUnit
                end
                AddPrestigeLevelToTooltip(tooltip, unit)
            end
            -- Let Blizzard finish populating the tooltip before appending our line.
            if C_Timer and type(C_Timer.After) == "function" then
                C_Timer.After(0, apply)
            else
                apply()
            end
        end

        -- Tooltip sharing is optional: never let a client-specific tooltip hook
        -- prevent the core addon (including XP/event tracking) from initializing.
        if type(hooksecurefunc) == "function" then
            local hookOK, hookError = pcall(hooksecurefunc, GameTooltip, "SetUnit", function(tooltip, unit)
                QueuePrestigeTooltipUpdate(tooltip, unit)
            end)
            if not hookOK then
                Print("Tooltip sharing unavailable: " .. tostring(hookError))
            end
        end
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
eventFrame:RegisterEvent("QUEST_COMPLETE")
eventFrame:RegisterEvent("QUEST_TURNED_IN")
eventFrame:RegisterEvent("PARTY_KILL")
eventFrame:RegisterEvent("UNIT_DIED")
eventFrame:RegisterEvent("PLAYER_TARGET_DIED")
eventFrame:RegisterEvent("UNIT_FLAGS")
eventFrame:RegisterEvent("NAME_PLATE_UNIT_ADDED")
eventFrame:RegisterEvent("UNIT_NAME_UPDATE")
eventFrame:RegisterEvent("PLAYER_TARGET_CHANGED")
eventFrame:RegisterEvent("UPDATE_MOUSEOVER_UNIT")
eventFrame:RegisterEvent("ENCOUNTER_START")
eventFrame:RegisterEvent("ENCOUNTER_END")
eventFrame:RegisterEvent("CHAT_MSG_ADDON")
eventFrame:RegisterEvent("ACHIEVEMENT_EARNED")
eventFrame:RegisterEvent("CRITERIA_COMPLETE")
eventFrame:RegisterEvent("RECEIVED_ACHIEVEMENT_LIST")
eventFrame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
eventFrame:RegisterEvent("ZONE_CHANGED")

local addonInitialized = false
local initializationInProgress = false
local initializationAttempts = 0
local initializationNoticeShown = false

local function InitializeAddon()
    if addonInitialized or initializationInProgress then return end

    initializationInProgress = true
    initializationAttempts = initializationAttempts + 1

    if not initializationNoticeShown then
        initializationNoticeShown = true
        Print("Initialization started...")
    end

    local stage = "database"
    local success, errorMessage = pcall(function()
        InitializeDatabase()

        stage = "Prestige HUD"
        CreatePrestigeHUD()

        stage = "Prestige progress"
        ReconcilePrestigeProgress(ForeverPrestigeDB)

        stage = "zone tracking"
        RegisterVisitedZone()

        stage = "legacy achievements"
        ImportNativeLegacyAchievements()

        stage = "quest synchronization"
        SyncCompletedQuests()

        stage = "tooltip sharing"
        InstallPrestigeTooltipSharing()

        stage = "main window"
        OpenPrestigeUI()

        if C_Timer and type(C_Timer.After) == "function" then
            C_Timer.After(5, SyncCompletedQuests)
            C_Timer.After(15, SyncCompletedQuests)
            C_Timer.After(30, SyncCompletedQuests)
        end
    end)

    initializationInProgress = false

    if not success then
        Print("Initialization failed at " .. stage .. ": " .. tostring(errorMessage))
        return
    end

    addonInitialized = true
    Print("Loaded successfully. Use /prestige for commands.")
end

local function ScheduleInitialization(delay)
    if C_Timer and type(C_Timer.After) == "function" then
        C_Timer.After(delay or 0, InitializeAddon)
    else
        InitializeAddon()
    end
end

local function HandleWorldEntry()
    InitializeAddon()

    if addonInitialized then
        local ok, err = pcall(function()
            CreatePrestigeHUD()
            SyncCompletedQuests()
        end)
        if not ok then
            Print("World-entry refresh failed: " .. tostring(err))
        end
    end
end

eventFrame:RegisterEvent("ADDON_LOADED")

eventFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "ADDON_LOADED" then
        local loadedAddon = ...
        if loadedAddon == ADDON_NAME then
            -- SavedVariables are ready at ADDON_LOADED. Do not gate this on
            -- IsLoggedIn(), which can still be false during initial loading.
            ScheduleInitialization(0.1)
        end
        return
    elseif event == "PLAYER_LOGIN" then
        ScheduleInitialization(0.1)
        return
    elseif event == "PLAYER_ENTERING_WORLD" then
        -- /reload does not require a fresh PLAYER_LOGIN. Retry after the
        -- loading transition so the same path works for login and reload.
        ScheduleInitialization(0.5)
        if C_Timer and type(C_Timer.After) == "function" then
            C_Timer.After(2, HandleWorldEntry)
            C_Timer.After(5, HandleWorldEntry)
        else
            HandleWorldEntry()
        end
        return
    end

    if not addonInitialized then return end

    if event == "ACHIEVEMENT_EARNED" then
        local achievementID = ...
        ImportNativeLegacyAchievements(achievementID)
        return
    elseif event == "RECEIVED_ACHIEVEMENT_LIST" then
        -- The client event carries no achievement IDs. Refresh known imports
        -- and the fixed Spelunker criteria; new IDs arrive via ACHIEVEMENT_EARNED.
        ImportNativeLegacyAchievements()
        return
    elseif event == "CRITERIA_COMPLETE" then
        local criteriaID = ...
        if LEGACY_DUNGEON_CRITERIA_LOOKUP[tostring(criteriaID)] then
            ImportNativeLegacyAchievements()
        end
        return
    elseif event == "ZONE_CHANGED_NEW_AREA" or event == "ZONE_CHANGED" then
        RegisterVisitedZone()
        return
    end

    if event == "CHAT_MSG_ADDON" then
        local prefix, message, channel, sender = ...
        if prefix == PRESTIGE_COMM_PREFIX and sender and channel == "WHISPER" then
            if message == "Q" then
                SendPrestigeAddonMessage("L:" .. tostring(ForeverPrestigeDB.prestigeLevel or 0), sender)
            else
                local receivedLevel = tostring(message or ""):match("^L:(%d+)$")
                if receivedLevel then
                    PRESTIGE_PEERS[NormalizePlayerKey(sender)] = {
                        level = tonumber(receivedLevel) or 0,
                        receivedAt = GetTime and GetTime() or 0,
                    }
                    RefreshPrestigeTooltipForSender(sender)
                end
            end
        end
        return
    end

    if event == "ENCOUNTER_START" then
        local encounterID, encounterName = ...
        ACTIVE_ENCOUNTER = {
            id = encounterID,
            name = encounterName,
            normalizedName = NormalizeCreatureName(encounterName),
            bossKillCredited = false,
        }
        return

    elseif event == "ENCOUNTER_END" then
        local encounterID, encounterName, difficultyID, groupSize, success, unitStatus = ...
        local active = ACTIVE_ENCOUNTER
        if active and active.id == encounterID then
            -- If the ordinary death path did not identify the boss, the
            -- successful encounter completion is the authoritative fallback.
            if success == 1 and not active.bossKillCredited
                and UnitLevel("player") >= 60 then
                ENCOUNTER_KILL_SERIAL = ENCOUNTER_KILL_SERIAL + 1
                local bossName = encounterName or active.name or "Dungeon boss"
                local syntheticGUID = "ENCOUNTER-" .. tostring(encounterID)
                    .. "-" .. tostring(ENCOUNTER_KILL_SERIAL)
                RegisterKill(ForeverPrestigeDB, syntheticGUID, "worldboss", bossName)
                KILL_EVENT_DIAGNOSTICS.creditedKills =
                    KILL_EVENT_DIAGNOSTICS.creditedKills + 1
            end
            ACTIVE_ENCOUNTER = nil
        end
        return
    end
    if event == "NAME_PLATE_UNIT_ADDED" then
        local unit = ...
        ResetNameplateCredit(unit)

    elseif event == "UNIT_NAME_UPDATE" or event == "PLAYER_TARGET_CHANGED"
        or event == "UPDATE_MOUSEOVER_UNIT" then
        local unit = ...
        if type(unit) == "string" then
            CacheNameplateName(unit)
        else
            CacheNameplateName("target")
            CacheNameplateName("mouseover")
            CacheNameplateName("focus")
        end

    elseif event == "QUEST_COMPLETE" then
        if UnitLevel("player") >= 60 then
            CaptureQuestRewardXP()
        end
        return

    elseif event == "QUEST_TURNED_IN" then
        if UnitLevel("player") < 60 then
            return
        end

        local questID, xpReward = ...

        if not questID then
            Print("Quest event received without a quest ID.")
            return
        end

        local questXP = GetQuestPrestigeXP(questID, xpReward)
        local registered = RegisterQuest(
            ForeverPrestigeDB,
            questID,
            questXP
        )

        if registered then
            if questXP > 0 then
                Print("Unique quest recorded: +" .. questXP .. " Prestige XP.")
            else
                Print("Unique quest recorded, but the client did not expose its base XP reward.")
            end
        end

    elseif event == "PARTY_KILL" then
        local attackerGUID, targetGUID = ...
        HandlePartyKill(attackerGUID, targetGUID)

    elseif event == "UNIT_DIED" then
        local targetGUID = ...
        HandleUnitDied(targetGUID)
    elseif event == "PLAYER_TARGET_DIED" then
        HandlePlayerTargetDied()
    elseif event == "UNIT_FLAGS" then
        local unit = ...
        HandleUnitFlags(unit)
    end
end)

-- =========================================================
-- INITIALIZATION
-- =========================================================
-- SavedVariables and the player UI are initialized at PLAYER_LOGIN above,
-- after the client has finished loading the character's persisted profile.
