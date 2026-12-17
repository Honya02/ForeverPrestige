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
        icon = "Interface\\Icons\\INV_Misc_Compass_01",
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

-- Prestige ring tiers: the frame color becomes more distinctive as the
-- character reaches higher milestones.
local function GetPrestigeMilestoneTexture(level)
    level = tonumber(level) or 0
    if level >= 1000 then return "Interface\\Icons\\Achievement_Leader" end
    if level >= 500 then return "Interface\\Icons\\Achievement_Gladiator_01" end
    if level >= 250 then return "Interface\\Icons\\INV_Misc_Orb_05" end
    if level >= 100 then return "Interface\\Icons\\Achievement_Boss_Archimonde" end
    if level >= 50 then return "Interface\\Icons\\INV_Enchant_EssenceEternalLarge" end
    if level >= 25 then return "Interface\\Icons\\Achievement_Explorer" end
    if level >= 10 then return "Interface\\Icons\\Achievement_Level_20" end
    return "Interface\\Icons\\INV_Misc_Coin_01"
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
    if PRESTIGE_HUD.level.crest then
        PRESTIGE_HUD.level.crest:SetTexture(GetPrestigeMilestoneTexture(level))
        PRESTIGE_HUD.level.crest:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        PRESTIGE_HUD.level.crest:SetVertexColor(1, 1, 1, 1)
    end
    ApplyPrestigeHUDFont(PRESTIGE_HUD.level.number, settings.prestigeLevelFont, 25)
    ApplyPrestigeHUDFont(PRESTIGE_HUD.level.label, settings.prestigeLevelFont, 8)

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

        -- Each prestige tier receives its own native WoW icon texture.
        level.crest = level:CreateTexture(nil, "ARTWORK")
        level.crest:SetSize(88, 88)
        level.crest:SetPoint("CENTER", level, "CENTER", 0, 0)

        level.label = level:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        level.label:SetPoint("CENTER", level, "CENTER", 0, 15)
        level.label:SetText("PRESTIGE")
        level.label:SetJustifyH("CENTER")
        level.label:SetTextColor(1.00, 0.84, 0.56, 1)
        level.label:SetShadowColor(0, 0, 0, 1)
        level.label:SetShadowOffset(0, -1)

        level.number = level:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        level.number:SetPoint("CENTER", level, "CENTER", 0, -5)
        level.number:SetJustifyH("CENTER")
        level.number:SetTextColor(1, 0.91, 0.72)
        level.number:SetShadowColor(0, 0, 0, 1)
        level.number:SetShadowOffset(1, -1)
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

local function GetQuestPrestigeXP(questID, eventXP)
    local awardedXP = tonumber(eventXP) or 0
    if awardedXP > 0 then return math.floor(awardedXP) end

    -- At level 60 the event's awarded XP is commonly zero. Ask the quest
    -- reward API for its base reward as a fallback (second return value).
    if GetQuestLogRewardXP then
        local ok, totalXP, baseXP = pcall(GetQuestLogRewardXP, questID)
        if ok then
            baseXP = tonumber(baseXP) or 0
            totalXP = tonumber(totalXP) or 0
            if baseXP > 0 then return math.floor(baseXP) end
            if totalXP > 0 then return math.floor(totalXP) end
        end
    end
    return 0
end

local LEGACY_DUNGEON_CRITERIA_LOOKUP = {}

local function ImportNativeLegacyAchievements()
    if not ForeverPrestigeAccountDB then return end
    if type(GetCategoryList) ~= "function" or type(GetCategoryNumAchievements) ~= "function"
        or type(GetAchievementInfo) ~= "function" then
        Print("Legacy import unavailable: native achievement API not exposed by this client.")
        return
    end

    local ok, categories = pcall(GetCategoryList)
    if not ok or type(categories) ~= "table" then
        Print("Legacy import waiting for the native achievement list.")
        return
    end

    local imported = 0
    local seen = {}
    for _, categoryID in ipairs(categories) do
        local countOK, count = pcall(GetCategoryNumAchievements, categoryID, true)
        if countOK and type(count) == "number" then
            for index = 1, count do
                local infoOK, achievementID, achievementName, points, completed,
                    month, day, year, description, flags, icon, rewardText,
                    isGuild, wasEarnedByMe, earnedBy, isStatistic =
                    pcall(GetAchievementInfo, categoryID, index)
                if infoOK and type(achievementID) == "number" and not seen[achievementID] then
                    seen[achievementID] = true
                    local key = tostring(achievementID)
                    local meta = ForeverPrestigeAccountDB.legacyAchievementMeta[key] or {}
                    meta.name = type(achievementName) == "string" and achievementName or ("Legacy Challenge " .. key)
                    if type(icon) == "number" and icon > 0 then
                meta.icon = icon
            elseif type(icon) == "string" and icon ~= "" then
                meta.icon = icon
            end
            if type(meta.icon) ~= "number" and (type(meta.icon) ~= "string" or meta.icon == "") then
                meta.icon = "Interface\\Icons\\Achievement_General"
            end
                    meta.description = type(description) == "string" and description or "Complete this native WoW Forever Legacy challenge."
                    meta.category = "Legacy"
                    if type(GetCategoryInfo) == "function" then
                        local categoryOK, categoryName = pcall(GetCategoryInfo, categoryID)
                        if categoryOK and type(categoryName) == "string" and categoryName ~= "" then
                            meta.nativeCategory = categoryName
                        end
                    end
                    meta.completed = meta.completed or completed == true
                    ForeverPrestigeAccountDB.legacyAchievementMeta[key] = meta

                    if completed and not ForeverPrestigeAccountDB.legacyAchievementIDs[key] then
                        ForeverPrestigeAccountDB.legacyAchievementIDs[key] = true
                        imported = imported + 1
                    end

                    if not isStatistic then
                        local definitionID = "LEGACY_NATIVE_" .. key
                        local exists = false
                        for _, definition in ipairs(ACHIEVEMENTS) do
                            if definition.id == definitionID then exists = true break end
                        end
                        if not exists then
                            ACHIEVEMENTS[#ACHIEVEMENTS + 1] = {
                                id = definitionID,
                                icon = meta.icon or "Interface/Icons/Achievement_General",
                                category = meta.category,
                                name = meta.name,
                                description = meta.description,
                                type = "accountFlag",
                                nativeAchievementID = achievementID,
                                target = 1,
                                reward = math.max(10000, math.min(50000, (tonumber(points) or 1) * 10000)),
                            }
                        end
                    end
                end
            end
        end
    end

    local total = 0
    for _ in pairs(ForeverPrestigeAccountDB.legacyAchievementIDs) do total = total + 1 end
    ForeverPrestigeAccountDB.legacyAchievements = total

    -- WoW Forever's three native Spelunker achievements expose each dungeon
    -- wing as a criterion. Mirror those criteria as individual account-wide
    -- achievements, so past clears are imported and future clears sync too.
    local spelunkerIDs = { 62031, 62032, 62033 }
    for _, achievementID in ipairs(spelunkerIDs) do
        local parentIcon
        if type(GetAchievementInfo) == "function" then
            local parentOK, _, _, _, _, _, _, _, _, _, nativeIcon = pcall(GetAchievementInfo, achievementID)
            if parentOK and (type(nativeIcon) == "string" or type(nativeIcon) == "number") then
                parentIcon = nativeIcon
            end
        end
        if type(GetAchievementNumCriteria) == "function"
            and type(GetAchievementCriteriaInfo) == "function" then
            local criteriaOK, criteriaCount = pcall(GetAchievementNumCriteria, achievementID)
            if criteriaOK and type(criteriaCount) == "number" then
                for index = 1, criteriaCount do
                    local infoOK, criteriaName, _, completed, quantity, required, _, _, _, _, criteriaID =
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
                            if definition.id == definitionID then exists = true break end
                        end
                        if not exists then
                            ACHIEVEMENTS[#ACHIEVEMENTS + 1] = {
                                id = definitionID,
                                icon = parentIcon or "Interface/Icons/Achievement_Dungeon",
                                category = "Dungeons & Raids",
                                name = criteriaName,
                                description = "Complete " .. criteriaName .. " (native WoW Forever Legacy challenge).",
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
        Print("Imported " .. imported .. " previously completed native achievements.")
    end
    -- Synchronize account-wide unlocks to this character without re-paying
    -- achievements already claimed by another character.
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

    if imported > 0 then
        local total = 0
        for _ in pairs(profile.completedQuestIDs) do total = total + 1 end
        profile.completedQuests = total
        Print("Imported " .. FormatNumber(imported)
            .. " previously completed quests (" .. FormatNumber(total)
            .. " unique quests total).")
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
        local completedIDs = {}
        local ok, returned = pcall(GetQuestsCompleted, completedIDs)
        if ok then
            if type(returned) == "table" then completedIDs = returned end
            local imported = ImportCompletedQuests(ForeverPrestigeDB, completedIDs)
            if imported > 0 then return imported end
        end
    end

    -- Query the server; QUEST_QUERY_COMPLETE imports the populated table.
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
    -- A GUID may no longer resolve after death. Default to a normal mob so
    -- the kill is still credited; use a live token only to refine the reward.
    if type(UnitTokenFromGUID) == "function"
        and type(UnitGUID) == "function"
        and type(UnitClassification) == "function" then
        local ok, classification, unitToken = pcall(function()
            local token = UnitTokenFromGUID(targetGUID)
            if not token or UnitGUID(token) ~= targetGUID then
                return nil, nil
            end
            return UnitClassification(token), token
        end)

        if ok and not IsSecretValue(classification)
            and type(classification) == "string" then
            return classification, unitToken
        end
    end

    return "normal", nil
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
        if type(hooksecurefunc) == "function" then
            hooksecurefunc(GameTooltip, "SetUnit", function(tooltip, unit)
                AddPrestigeLevelToTooltip(tooltip, unit)
            end)
        end
        if GameTooltip.HookScript then
            GameTooltip:HookScript("OnTooltipSetUnit", function(tooltip)
                if not tooltip.GetUnit then return end
                local _, unit = tooltip:GetUnit()
                AddPrestigeLevelToTooltip(tooltip, unit)
            end)
            GameTooltip:HookScript("OnTooltipCleared", function(tooltip)
                tooltip.__foreverPrestigeUnit = nil
            end)
        end
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
eventFrame:RegisterEvent("QUEST_QUERY_COMPLETE")
eventFrame:RegisterEvent("QUEST_TURNED_IN")
eventFrame:RegisterEvent("PARTY_KILL")
eventFrame:RegisterEvent("UNIT_DIED")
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

eventFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_LOGIN" then
        if not addonInitialized then
            addonInitialized = true
            InitializeDatabase()
            CreatePrestigeHUD()
            ReconcilePrestigeProgress(ForeverPrestigeDB)
            RegisterVisitedZone()
            ImportNativeLegacyAchievements()
            SyncCompletedQuests()
            InstallPrestigeTooltipSharing()
            Print("Loaded successfully. Use /prestige for commands.")
        end
        return
    end

    if not addonInitialized then return end

    if event == "PLAYER_ENTERING_WORLD" then
        SyncCompletedQuests()
        return
    elseif event == "QUEST_QUERY_COMPLETE" then
        if type(GetQuestsCompleted) == "function" then
            local completedIDs = {}
            local ok, returned = pcall(GetQuestsCompleted, completedIDs)
            if ok then
                if type(returned) == "table" then completedIDs = returned end
                ImportCompletedQuests(ForeverPrestigeDB, completedIDs)
            end
        end
        return
    elseif event == "RECEIVED_ACHIEVEMENT_LIST" or event == "ACHIEVEMENT_EARNED" then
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
    end
end)

-- =========================================================
-- INITIALIZATION
-- =========================================================
-- SavedVariables and the player UI are initialized at PLAYER_LOGIN above,
-- after the client has finished loading the character's persisted profile.
