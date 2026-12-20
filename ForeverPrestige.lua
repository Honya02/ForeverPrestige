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
        icon = "Interface\\Icons\\INV_Misc_Book_11",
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
        icon = "Interface\\Icons\\INV_Misc_Book_07",
        category = "Questing",
        name = "The Eternal Questmaster",
        description = "Complete 6,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 6000,
        reward = 1000000,
    },

    -- Additional Questing milestones. Progress is based exclusively on the
    -- unique numeric Quest IDs reported by WoW Forever's quest APIs/events.


    -- A small set of genuinely distinct quest types. Every Quest ID is assigned
    -- to at most one subtype; location and continent completion are tracked separately.
    {
        id = "QUEST_PROFESSION_10",
        icon = "Interface\\Icons\\Trade_BlackSmithing",
        category = "Questing",
        name = "Trade & Tradition 10",
        description = "Complete 10 unique profession quests in WoW Forever.",
        type = "stat",
        stat = "questProfession",
        target = 10,
        reward = 40000,
    },
    {
        id = "QUEST_DUNGEON_10",
        icon = "Interface\\Icons\\INV_Misc_Key_03",
        category = "Questing",
        name = "Dungeon Delver 10",
        description = "Complete 10 unique dungeon quests in WoW Forever.",
        type = "stat",
        stat = "questDungeon",
        target = 10,
        reward = 40000,
    },
    {
        id = "QUEST_RAID_5",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_15",
        category = "Questing",
        name = "Raid Campaigner 5",
        description = "Complete 5 unique raid quests in WoW Forever.",
        type = "stat",
        stat = "questRaid",
        target = 5,
        reward = 25000,
    },
    {
        id = "QUEST_GROUP_10",
        icon = "Interface\\Icons\\Ability_Warrior_BattleShout",
        category = "Questing",
        name = "Strength in Numbers 10",
        description = "Complete 10 unique group quests in WoW Forever.",
        type = "stat",
        stat = "questGroup",
        target = 10,
        reward = 40000,
    },
    {
        id = "QUEST_PVP_10",
        icon = "Interface\\Icons\\Ability_Rogue_Ambush",
        category = "Questing",
        name = "Call to Arms 10",
        description = "Complete 10 unique PvP quests in WoW Forever.",
        type = "stat",
        stat = "questPvP",
        target = 10,
        reward = 40000,
    },
    {
        id = "QUEST_HEROIC_5",
        icon = "Interface\\Icons\\INV_Misc_Key_03",
        category = "Questing",
        name = "Heroic Undertakings 5",
        description = "Complete 5 unique heroic quests in WoW Forever.",
        type = "stat",
        stat = "questHeroic",
        target = 5,
        reward = 25000,
    },
    {
        id = "QUEST_LEGENDARY_1",
        icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
        category = "Questing",
        name = "Legendary Deeds 1",
        description = "Complete 1 unique legendary quests in WoW Forever.",
        type = "stat",
        stat = "questLegendary",
        target = 1,
        reward = 15000,
    },

    -- Repeatable quest achievements use the client's IsRepeatableQuest metadata.
    {
        id = "QUEST_REPEATABLE_UNIQUE_1",
        icon = "Interface\\Icons\\INV_Misc_Note_01",
        category = "Questing",
        name = "A Familiar Task",
        description = "Complete 1 unique repeatable quest.",
        type = "stat",
        stat = "repeatableQuests",
        target = 1,
        reward = 15000,
    },
    {
        id = "QUEST_REPEATABLE_UNIQUE_5",
        icon = "Interface\\Icons\\INV_Scroll_02",
        category = "Questing",
        name = "Routine Adventurer",
        description = "Complete 5 unique repeatable quests.",
        type = "stat",
        stat = "repeatableQuests",
        target = 5,
        reward = 25000,
    },
    {
        id = "QUEST_REPEATABLE_UNIQUE_10",
        icon = "Interface\\Icons\\INV_Misc_Book_09",
        category = "Questing",
        name = "Creature of Habit",
        description = "Complete 10 unique repeatable quests.",
        type = "stat",
        stat = "repeatableQuests",
        target = 10,
        reward = 40000,
    },
    {
        id = "QUEST_REPEATABLE_UNIQUE_25",
        icon = "Interface\\Icons\\INV_Misc_Book_11",
        category = "Questing",
        name = "Master of the Daily Grind",
        description = "Complete 25 unique repeatable quests.",
        type = "stat",
        stat = "repeatableQuests",
        target = 25,
        reward = 60000,
    },
    {
        id = "QUEST_REPEATABLE_TURNINS_10",
        icon = "Interface\\Icons\\INV_Misc_Note_01",
        category = "Questing",
        name = "Back Again",
        description = "Turn in repeatable quests 10 times.",
        type = "stat",
        stat = "repeatableQuestCompletions",
        target = 10,
        reward = 20000,
    },
    {
        id = "QUEST_REPEATABLE_TURNINS_25",
        icon = "Interface\\Icons\\INV_Scroll_02",
        category = "Questing",
        name = "A Regular Customer",
        description = "Turn in repeatable quests 25 times.",
        type = "stat",
        stat = "repeatableQuestCompletions",
        target = 25,
        reward = 35000,
    },
    {
        id = "QUEST_REPEATABLE_TURNINS_50",
        icon = "Interface\\Icons\\INV_Scroll_03",
        category = "Questing",
        name = "The Long Haul",
        description = "Turn in repeatable quests 50 times.",
        type = "stat",
        stat = "repeatableQuestCompletions",
        target = 50,
        reward = 50000,
    },
    {
        id = "QUEST_REPEATABLE_TURNINS_100",
        icon = "Interface\\Icons\\INV_Misc_Map_01",
        category = "Questing",
        name = "Azeroth's Errand Runner",
        description = "Turn in repeatable quests 100 times.",
        type = "stat",
        stat = "repeatableQuestCompletions",
        target = 100,
        reward = 75000,
    },
    {
        id = "QUEST_REPEATABLE_TURNINS_250",
        icon = "Interface\\Icons\\INV_Misc_Book_09",
        category = "Questing",
        name = "Never Miss a Reset",
        description = "Turn in repeatable quests 250 times.",
        type = "stat",
        stat = "repeatableQuestCompletions",
        target = 250,
        reward = 100000,
    },
    {
        id = "QUEST_REPEATABLE_TURNINS_500",
        icon = "Interface\\Icons\\INV_Misc_Book_11",
        category = "Questing",
        name = "Endless Errands",
        description = "Turn in repeatable quests 500 times.",
        type = "stat",
        stat = "repeatableQuestCompletions",
        target = 500,
        reward = 150000,
    },

    -- PRESTIGE
    {
        id = "PRESTIGE_1",
        icon = "Interface\\Icons\\INV_Misc_Gem_Amethyst_01",
        category = "Prestige",
        name = "The Beginning",
        description = "Reach Prestige 1.",
        type = "prestige",
        target = 1,
        reward = 25000,
    },
    {
        id = "PRESTIGE_10",
        icon = "Interface\\Icons\\INV_Misc_Gem_Ruby_01",
        category = "Prestige",
        name = "Rising Star",
        description = "Reach Prestige 10.",
        type = "prestige",
        target = 10,
        reward = 50000,
    },
    {
        id = "PRESTIGE_50",
        icon = "Interface\\Icons\\INV_Misc_Gem_Emerald_01",
        category = "Prestige",
        name = "Prestige Veteran",
        description = "Reach Prestige 50.",
        type = "prestige",
        target = 50,
        reward = 100000,
    },
    {
        id = "PRESTIGE_100",
        icon = "Interface\\Icons\\INV_Misc_Gem_Sapphire_01",
        category = "Prestige",
        name = "Prestige Champion",
        description = "Reach Prestige 100.",
        type = "prestige",
        target = 100,
        reward = 200000,
    },
    {
        id = "PRESTIGE_250",
        icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
        category = "Prestige",
        name = "Prestige Elite",
        description = "Reach Prestige 250.",
        type = "prestige",
        target = 250,
        reward = 25000,
    },
    {
        id = "PRESTIGE_500",
        icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
        category = "Prestige",
        name = "Prestige Master",
        description = "Reach Prestige 500.",
        type = "prestige",
        target = 500,
        reward = 35000,
    },
    {
        id = "PRESTIGE_750",
        icon = "Interface\\Icons\\INV_Misc_Gem_Crystal_01",
        category = "Prestige",
        name = "Prestige Grandmaster",
        description = "Reach Prestige 750.",
        type = "prestige",
        target = 750,
        reward = 40000,
    },
    {
        id = "PRESTIGE_1000",
        icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
        category = "Prestige",
        name = "Prestige Legend",
        description = "Reach Prestige 1,000.",
        type = "prestige",
        target = 1000,
        reward = 50000,
    },
    {
        id = "PRESTIGE_1250",
        icon = "Interface\\Icons\\INV_Misc_Gem_Amethyst_01",
        category = "Prestige",
        name = "Prestige Mythic",
        description = "Reach Prestige 1,250.",
        type = "prestige",
        target = 1250,
        reward = 60000,
    },
    {
        id = "PRESTIGE_1500",
        icon = "Interface\\Icons\\INV_Misc_Gem_Ruby_01",
        category = "Prestige",
        name = "Prestige Ascendant",
        description = "Reach Prestige 1,500.",
        type = "prestige",
        target = 1500,
        reward = 75000,
    },
    {
        id = "PRESTIGE_2500",
        icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
        category = "Prestige",
        name = "Eternal",
        description = "Reach Prestige 2,500.",
        type = "prestige",
        target = 2500,
        reward = 100000,
    },
    {
        id = "PRESTIGE_5000",
        icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
        category = "Prestige",
        name = "Beyond Eternity",
        description = "Reach Prestige 5,000.",
        type = "prestige",
        target = 5000,
        reward = 150000,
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
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_15",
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
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_16",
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
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_17",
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
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_18",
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
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_14",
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
        icon = "Interface\\Icons\\INV_Misc_Map_01",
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
        icon = "Interface\\Icons\\INV_Misc_Map_01",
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
        icon = "Interface\\Icons\\INV_Misc_Map_01",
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
        icon = "Interface\\Icons\\INV_Misc_Book_09",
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
        icon = "Interface\\Icons\\INV_Misc_Key_03",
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
        icon = "Interface\\Icons\\INV_Misc_Book_11",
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
        icon = "Interface\\Icons\\INV_Misc_Book_07",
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
        icon = "Interface\\Icons\\INV_Misc_Book_09",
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
        icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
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
        icon = "Interface\\Icons\\INV_Misc_Gem_Amethyst_01",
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
        icon = "Interface\\Icons\\INV_Misc_Key_03",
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
        icon = "Interface\\Icons\\INV_Misc_Key_03",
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
        icon = "Interface\\Icons\\INV_Misc_Key_03",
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
        icon = "Interface\\Icons\\INV_Misc_Key_03",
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
        icon = "Interface\\Icons\\INV_Misc_Key_03",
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
        icon = "Interface\\Icons\\INV_Misc_Book_11",
        category = "Legacy",
        name = "Legacy 1000",
        description = "Have 1000 native WoW Forever achievements completed.",
        type = "accountStat",
        stat = "legacyAchievements",
        target = 1000,
        reward = 1250000,
    },
}

-- Every achievement receives a usable icon path. Normalize accidental repeated
-- separators from older definitions and fall back by category when metadata is absent.
local ACHIEVEMENT_ICON_FALLBACKS = {
    Questing = "Interface\\Icons\\INV_Misc_Note_01",
    Prestige = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
    Combat = "Interface\\Icons\\Ability_MeleeDamage",
    Exploration = "Interface\\Icons\\INV_Misc_Map_01",
    Legacy = "Interface\\Icons\\INV_Misc_Book_09",
    Collection = "Interface\\Icons\\INV_Misc_Book_09",
    ["Dungeons & Raids"] = "Interface\\Icons\\INV_Misc_Key_03",
}

local function EnsureAchievementIcons()
    for _, achievement in ipairs(ACHIEVEMENTS) do
        local icon = achievement.icon
        if type(icon) == "string" and icon ~= "" then
            icon = icon:gsub("\\+", "\\")
        else
            icon = nil
        end
        if not icon or icon:sub(1, 16) ~= "Interface\\Icons\\"
            or icon:find("Interface\\Icons\\Achievement_", 1, true) then
            icon = ACHIEVEMENT_ICON_FALLBACKS[achievement.category]
                or ACHIEVEMENT_ICON_FALLBACKS.Questing
        end
        achievement.icon = icon
    end
end

EnsureAchievementIcons()

-- =========================================================
-- PROFILE INITIALIZATION / DATA MIGRATION
-- =========================================================

local function InitializeProfile(profile)
    profile.prestigeLevel = math.max(0, tonumber(profile.prestigeLevel) or 0)
    profile.currentXP = math.max(0, tonumber(profile.currentXP) or 0)
    profile.completedQuests = math.max(0, tonumber(profile.completedQuests) or 0)
    profile.completedQuestIDs = type(profile.completedQuestIDs) == "table" and profile.completedQuestIDs or {}
    profile.questMetadataIDs = type(profile.questMetadataIDs) == "table" and profile.questMetadataIDs or {}
    profile.questLocationQuestIDs = type(profile.questLocationQuestIDs) == "table" and profile.questLocationQuestIDs or {}
    profile.repeatableQuestIDs = type(profile.repeatableQuestIDs) == "table" and profile.repeatableQuestIDs or {}
    profile.history = type(profile.history) == "table" and profile.history or {}
    profile.achievements = type(profile.achievements) == "table" and profile.achievements or {}
    profile.recentAchievements = type(profile.recentAchievements) == "table" and profile.recentAchievements or {}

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

    profile.stats = type(profile.stats) == "table" and profile.stats or {}
    profile.stats.dungeons = tonumber(profile.stats.dungeons) or 0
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
    profile.stats.questNormal = profile.stats.questNormal or 0
    profile.stats.questProfession = profile.stats.questProfession or 0
    profile.stats.questDungeon = profile.stats.questDungeon or 0
    profile.stats.questRaid = profile.stats.questRaid or 0
    profile.stats.questGroup = profile.stats.questGroup or 0
    profile.stats.questPvP = profile.stats.questPvP or 0
    profile.stats.questHeroic = profile.stats.questHeroic or 0
    profile.stats.questLegendary = profile.stats.questLegendary or 0
    profile.stats.repeatableQuests = profile.stats.repeatableQuests or 0
    profile.stats.repeatableQuestCompletions = profile.stats.repeatableQuestCompletions or 0
    profile.visitedZoneIDs = type(profile.visitedZoneIDs) == "table" and profile.visitedZoneIDs or {}

    -- Recent GUIDs prevent duplicate kill events.
    profile.recentKillGUIDs = type(profile.recentKillGUIDs) == "table" and profile.recentKillGUIDs or {}
    profile.recentKillOrder = type(profile.recentKillOrder) == "table" and profile.recentKillOrder or {}

    -- Test profile support
    profile.testQuestCounter = math.max(0, tonumber(profile.testQuestCounter) or 0)

    profile.settings = type(profile.settings) == "table" and profile.settings or {}
    profile.settings.showMinimapButton = profile.settings.showMinimapButton ~= false
    profile.settings.minimapButtonAngle = tonumber(profile.settings.minimapButtonAngle) or 45
    profile.settings.showAchievementToast = profile.settings.showAchievementToast ~= false
    profile.settings.showPrestigeLevelTooltip = profile.settings.showPrestigeLevelTooltip ~= false
    profile.settings.showFloatingXP = profile.settings.showFloatingXP ~= false
    profile.settings.playAchievementSound = profile.settings.playAchievementSound ~= false
    profile.settings.useDefaultAchievementSound = profile.settings.useDefaultAchievementSound ~= false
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
    profile.settings.xpDisplayMode = profile.settings.xpDisplayMode == "NAMEPLATE" and "NAMEPLATE" or "FIXED"
    profile.settings.xpDuration = math.max(1, math.min(10, tonumber(profile.settings.xpDuration) or 3))
    profile.settings.xpFontSize = math.max(10, math.min(40, tonumber(profile.settings.xpFontSize) or 25))
    profile.settings.xpAlpha = math.max(0.1, math.min(1, tonumber(profile.settings.xpAlpha) or 1))
    profile.settings.xpScale = math.max(0.5, math.min(2, tonumber(profile.settings.xpScale) or 1))
    profile.settings.xpOutline = profile.settings.xpOutline ~= false
    profile.settings.xpStackSpacing = math.max(20, math.min(110, tonumber(profile.settings.xpStackSpacing) or 60))
    profile.settings.xpTravelDistance = math.max(20, math.min(180, tonumber(profile.settings.xpTravelDistance) or 72))
    profile.settings.toastDuration = math.max(2, math.min(12, tonumber(profile.settings.toastDuration) or 4.1))
    profile.settings.toastAlpha = math.max(0.1, math.min(1, tonumber(profile.settings.toastAlpha) or 1))
    profile.settings.toastFont = math.max(1, tonumber(profile.settings.toastFont) or 1)
    profile.settings.toastFontSize = math.max(9, math.min(24, tonumber(profile.settings.toastFontSize) or 13))
    profile.settings.toastBorderSize = math.max(0, math.min(8, tonumber(profile.settings.toastBorderSize) or 2))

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
    profile.settings.prestigeLevelNumberOffsetX = math.max(-40, math.min(40, tonumber(profile.settings.prestigeLevelNumberOffsetX) or 0))
    profile.settings.prestigeLevelNumberOffsetY = math.max(-40, math.min(40, tonumber(profile.settings.prestigeLevelNumberOffsetY) or 0))
    profile.settings.prestigeBarFont = math.max(1, tonumber(profile.settings.prestigeBarFont) or 1)
    profile.settings.prestigeLevelFont = math.max(1, tonumber(profile.settings.prestigeLevelFont) or 1)
    profile.settings.prestigeBarColor = math.max(1, tonumber(profile.settings.prestigeBarColor) or 2)
    profile.settings.prestigeTextColor = math.max(1, tonumber(profile.settings.prestigeTextColor) or 2)
    profile.settings.prestigeLevelFrameSize = math.max(112, math.min(220, tonumber(profile.settings.prestigeLevelFrameSize) or 160))
    profile.settings.prestigeLevelDiscSize = math.max(52, math.min(112, tonumber(profile.settings.prestigeLevelDiscSize) or 84))
    profile.settings.prestigeLevelRankFontSize = math.max(8, math.min(20, tonumber(profile.settings.prestigeLevelRankFontSize) or 10))
    profile.settings.prestigeLevelNumberAlpha = math.max(0.1, math.min(1, tonumber(profile.settings.prestigeLevelNumberAlpha) or 1))
    profile.settings.prestigeLevelRankOutline = profile.settings.prestigeLevelRankOutline ~= false
end

local function InitializeDatabase()
    InitializeProfile(ForeverPrestigeDB)

    ForeverPrestigeAccountDB = ForeverPrestigeAccountDB or {}
    ForeverPrestigeAccountDB.legacyAchievementIDs = ForeverPrestigeAccountDB.legacyAchievementIDs or {}
    ForeverPrestigeAccountDB.legacyAchievementMeta = ForeverPrestigeAccountDB.legacyAchievementMeta or {}
    ForeverPrestigeAccountDB.achievementClaims = ForeverPrestigeAccountDB.achievementClaims or {}
    ForeverPrestigeAccountDB.legacyDungeonCriteria = ForeverPrestigeAccountDB.legacyDungeonCriteria or {}
    ForeverPrestigeAccountDB.legacyDungeonCriteriaCount = tonumber(ForeverPrestigeAccountDB.legacyDungeonCriteriaCount) or 0
    ForeverPrestigeAccountDB.uiProfiles = ForeverPrestigeAccountDB.uiProfiles or {}
    ForeverPrestigeAccountDB.legacyAchievements = tonumber(ForeverPrestigeAccountDB.legacyAchievements) or 0

    ForeverPrestigeDB.test = ForeverPrestigeDB.test or {}
    InitializeProfile(ForeverPrestigeDB.test)
end

-- =========================================================
-- PRESTIGE XP
-- =========================================================

local PRESTIGE_XP_ANCHORS = {
    { level = 1, xp = 20000 },
    { level = 5, xp = 35000 },
    { level = 11, xp = 50000 },
    { level = 26, xp = 80000 },
    { level = 51, xp = 120000 },
    { level = 101, xp = 180000 },
    { level = 251, xp = 300000 },
    { level = 501, xp = 500000 },
    { level = 751, xp = 650000 },
    { level = 1001, xp = 800000 },
    { level = 1251, xp = 950000 },
    { level = 1501, xp = 1100000 },
}

-- Interpolate smoothly between milestone anchors. Beyond the final anchor,
-- progression continues indefinitely with a gentle linear increase.
local function GetRequiredXP(level)
    level = math.max(1, tonumber(level) or 1)
    for index = 2, #PRESTIGE_XP_ANCHORS do
        local previous = PRESTIGE_XP_ANCHORS[index - 1]
        local nextAnchor = PRESTIGE_XP_ANCHORS[index]
        if level <= nextAnchor.level then
            local progress = (level - previous.level) / (nextAnchor.level - previous.level)
            return math.floor(previous.xp + (nextAnchor.xp - previous.xp) * progress)
        end
    end
    local finalAnchor = PRESTIGE_XP_ANCHORS[#PRESTIGE_XP_ANCHORS]
    return math.floor(finalAnchor.xp + (level - finalAnchor.level) * 500)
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
    local options = {}
    if type(SOUNDKIT) == "table" then
        for key, soundKitID in pairs(SOUNDKIT) do
            if type(key) == "string" and type(soundKitID) == "number" and soundKitID > 0 then
                local label = key:gsub("_", " "):lower()
                label = label:gsub("(%a)([%w']*)", function(first, rest)
                    return first:upper() .. rest
                end)
                options[#options + 1] = {
                    key = key,
                    label = label .. " (" .. tostring(soundKitID) .. ")",
                    soundKitID = soundKitID,
                }
            end
        end
    end
    table.sort(options, function(first, second)
        return first.key < second.key
    end)
    ACHIEVEMENT_SOUND_OPTIONS = options
    return options
end

local function GetAchievementSoundOption(settings)
    settings = settings or GetNotificationSettings()
    if #ACHIEVEMENT_SOUND_OPTIONS == 0 then BuildAchievementSoundOptions() end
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

    if settings.useDefaultAchievementSound ~= false then
        -- Play the achievement sound bundled in the addon's root directory.
        -- This avoids depending on a similarly named file in the game client.
        if type(PlaySoundFile) == "function" then
            local ok, willPlay = pcall(
                PlaySoundFile,
                "Interface\\AddOns\\ForeverPrestige\\AchievmentSound1.ogg",
                "SFX"
            )
            if ok and willPlay then return end
        end
        Print("ForeverPrestige achievement sound could not be played. Verify that AchievmentSound1.ogg is installed and SFX is enabled.")
        return
    end

    local soundKitID = GetAchievementSoundKit(settings)
    if not soundKitID then
        Print("No custom SoundKit selected or SOUNDKIT is unavailable in this client.")
        return
    end

    -- Play custom SoundKit audio on the SFX channel.
    if type(PlaySound) == "function" then
        local ok = pcall(PlaySound, soundKitID, "SFX")
        if ok then return end
    end
    if C_Sound and type(C_Sound.PlaySound) == "function" then
        local ok = pcall(C_Sound.PlaySound, soundKitID, "SFX")
        if ok then return end
    end
    Print("Achievement sound playback failed. Check the WoW sound settings and selected sound.")
end

local XP_FLOATING_FRAMES = {
    active = {},
    diagnostics = {
        awards = 0,
        totalAwarded = 0,
        lastAmount = 0,
        lastSource = "None",
        lastAwardAt = "None",
        floatingErrors = 0,
        hudErrors = 0,
        uiErrors = 0,
        handlerErrors = 0,
        questCompleteEvents = 0,
        questTurnedInEvents = 0,
        lastQuestXP = 0,
        receivedPartyKillEvents = 0,
        receivedUnitDiedEvents = 0,
        receivedTargetDiedEvents = 0,
        receivedUnitFlagsEvents = 0,
        lastFloatingError = "None",
        lastHUDError = "None",
        lastUIError = "None",
        lastHandlerError = "None",
    },
}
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

-- ---------------------------------------------------------
-- Every font the client can load.
-- WoW has no API that lists font *files*, so the list is gathered from every
-- source that can name one: all global Font objects, LibSharedMedia (which
-- ElvUI and most font addons register into) and the well-known Blizzard files.
-- Saved settings store an index into XP_FONTS. The original list keeps its
-- indices; extra fonts get permanent slots from a registry in the account
-- database, so a selection never silently changes when addons come and go.
-- ---------------------------------------------------------
do
local XP_BASE_FONT_COUNT = #XP_FONTS
XP_FONTS.limit = XP_BASE_FONT_COUNT

local KNOWN_FONT_FILES = {
    { "Friz Quadrata", "Fonts\\FRIZQT__.TTF" }, { "Friz Quadrata (Cyrillic)", "Fonts\\FRIZQT___CYR.TTF" },
    { "Arial Narrow", "Fonts\\ARIALN.TTF" }, { "Morpheus", "Fonts\\MORPHEUS.TTF" },
    { "Morpheus (Cyrillic)", "Fonts\\MORPHEUS_CYR.TTF" }, { "Skurri", "Fonts\\SKURRI.TTF" },
    { "Skurri (Cyrillic)", "Fonts\\SKURRI_CYR.TTF" }, { "Damage Numbers", "Fonts\\K_Damage.TTF" },
    { "Page Text", "Fonts\\K_Pagetext.TTF" }, { "2002", "Fonts\\2002.TTF" }, { "2002 Bold", "Fonts\\2002B.TTF" },
    { "AR CrystalzcuheiGBK Demibold", "Fonts\\ARHei.ttf" }, { "AR ZhongkaiGBK Medium", "Fonts\\ARKai_C.ttf" },
    { "AR ZhongkaiGBK Medium (Combat)", "Fonts\\ARKai_T.ttf" }, { "Blizzard Heiti Bold", "Fonts\\bHEI01B.ttf" },
    { "Blizzard Heiti", "Fonts\\bHEI00M.ttf" }, { "Blizzard Kai", "Fonts\\bKAI00M.ttf" },
    { "Blizzard Lei", "Fonts\\bLEI00D.ttf" },
}

local function NormalizeFontPath(path)
    return string.lower((tostring(path):gsub("/", "\\")))
end

local function PrettyFontName(path)
    local file = tostring(path):match("([^\\/]+)$") or tostring(path)
    file = file:gsub("%.[Tt][Tt][Ff]$", "")
    file = file:gsub("%.[Oo][Tt][Ff]$", "")
    file = file:gsub("_+", " ")
    file = file:gsub("%s+$", "")
    return file ~= "" and file or tostring(path)
end

local function CollectFontCandidates()
    local candidates = {}
    local function Add(path, name)
        if type(path) ~= "string" or path == "" then return end
        local key = NormalizeFontPath(path)
        if not candidates[key] then
            candidates[key] = { path = path, name = name or PrettyFontName(path) }
        elseif name and candidates[key].fromFile then
            candidates[key].name = name
            candidates[key].fromFile = nil
        end
        if not name then candidates[key].fromFile = true end
    end

    -- LibSharedMedia registrations (names are the ones users know from ElvUI).
    local ok, lsm = pcall(function()
        return LibStub and LibStub("LibSharedMedia-3.0", true)
    end)
    if ok and lsm and type(lsm.HashTable) == "function" then
        local okTable, fonts = pcall(lsm.HashTable, lsm, "font")
        if okTable and type(fonts) == "table" then
            for name, path in pairs(fonts) do Add(path, tostring(name)) end
        end
    end

    -- Every Font object the UI defines.
    for _, value in pairs(_G) do
        if type(value) == "table" and type(value.GetObjectType) == "function" and type(value.GetFont) == "function" then
            local okType, objectType = pcall(value.GetObjectType, value)
            if okType and objectType == "Font" then
                local okFont, path = pcall(value.GetFont, value)
                if okFont then Add(path, nil) end
            end
        end
    end

    -- Well-known client files, verified by actually loading them.
    if UIParent and UIParent.CreateFontString then
        local probe = UIParent:CreateFontString(nil, "OVERLAY")
        for _, entry in ipairs(KNOWN_FONT_FILES) do
            local key = NormalizeFontPath(entry[2])
            if not candidates[key] then
                pcall(probe.SetFont, probe, "Fonts\\FRIZQT__.TTF", 12, "")
                local okSet = pcall(probe.SetFont, probe, entry[2], 12, "")
                local current = okSet and probe:GetFont() or nil
                if current and NormalizeFontPath(current) == key then
                    Add(entry[2], entry[1])
                end
            end
        end
    end
    return candidates
end

XP_FONTS.extend = function()
    local db = ForeverPrestigeAccountDB
    if type(db) ~= "table" then return end
    if type(db.fontRegistry) ~= "table" then db.fontRegistry = {} end
    local registry = db.fontRegistry

    local candidates = CollectFontCandidates()
    local baseSeen = {}
    for index = 1, XP_BASE_FONT_COUNT do
        if XP_FONTS[index] then baseSeen[NormalizeFontPath(XP_FONTS[index].path)] = true end
    end
    local registered = {}
    for _, path in ipairs(registry) do registered[NormalizeFontPath(path)] = true end

    local fresh = {}
    for key, candidate in pairs(candidates) do
        if not baseSeen[key] and not registered[key] then fresh[#fresh + 1] = candidate end
    end
    table.sort(fresh, function(a, b) return string.lower(a.name) < string.lower(b.name) end)
    for _, candidate in ipairs(fresh) do registry[#registry + 1] = candidate.path end

    local usedNames = {}
    for index = 1, XP_BASE_FONT_COUNT do
        if XP_FONTS[index] then usedNames[string.lower(XP_FONTS[index].name)] = true end
    end
    for index, path in ipairs(registry) do
        local key = NormalizeFontPath(path)
        local candidate = candidates[key]
        local slot = XP_BASE_FONT_COUNT + index
        if candidate and not baseSeen[key] then
            local name = candidate.name
            if usedNames[string.lower(name)] then
                name = name .. " (" .. PrettyFontName(candidate.path) .. ")"
            end
            usedNames[string.lower(name)] = true
            XP_FONTS[slot] = { name = name, path = candidate.path }
        else
            XP_FONTS[slot] = nil
        end
    end
    XP_FONTS.limit = XP_BASE_FONT_COUNT + #registry
end

end -- do (font discovery)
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

XP_FLOATING_FRAMES.UpdateFrame = function(self, delta)
    local elapsed = (self.xpElapsed or 0) + delta
    self.xpElapsed = elapsed

    local duration = self.xpDuration or 1
    local progress = math.min(elapsed / duration, 1)
    self:ClearAllPoints()
    self:SetPoint(self.xpAnchorPoint, UIParent, "CENTER",
        self.xpAnchorX, self.xpAnchorY + self.xpSign
            * (self.xpStackIndex * self.xpStackSpacing + progress * self.xpScrollDistance))

    if elapsed > self.xpFadeStart then
        self:SetAlpha(self.xpAlpha * math.max(0,
            1 - (elapsed - self.xpFadeStart) / math.max(0.01, duration - self.xpFadeStart)))
    else
        self:SetAlpha(1)
    end

    if elapsed >= duration then
        self.xpActive = false
        XP_FLOATING_FRAMES.active[self] = nil
        self:SetScript("OnUpdate", nil)
        self:Hide()
    end
end

-- Always give pooled floating text a valid base font. Some notifications have no
-- creature name, but still clear mobText with SetText(""); an uninitialized
-- FontString throws "font not set" in that path. Invalid custom fonts also
-- fall back to the client's standard font instead of breaking XP display.
XP_FLOATING_FRAMES.SetFont = function(fontString, font, size, outline)
    local path = type(font) == "table" and font.path or nil
    if type(path) == "string" and path ~= "" then
        local ok = pcall(fontString.SetFont, fontString, path, size, outline)
        local getOK, currentPath = pcall(fontString.GetFont, fontString)
        if ok and getOK and type(currentPath) == "string" and currentPath ~= "" then
            return true
        end
    end

    if GameFontNormal and type(fontString.SetFontObject) == "function" then
        local ok = pcall(fontString.SetFontObject, fontString, GameFontNormal)
        if ok then
            local getOK, currentPath = pcall(fontString.GetFont, fontString)
            if getOK and type(currentPath) == "string" and currentPath ~= "" then
                return true
            end
        end
    end

    local fallbackOK = pcall(fontString.SetFont, fontString, "Fonts\\FRIZQT__.TTF", size, outline)
    return fallbackOK
end

XP_FLOATING_FRAMES.CreateFrame = function()
    local frame = CreateFrame("Frame", nil, UIParent)
    frame:SetFrameStrata("HIGH")

    frame.xpText = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    frame.xpText:SetPoint("CENTER", frame, "CENTER", 0, 7)
    if frame.xpText.SetShadowOffset then frame.xpText:SetShadowOffset(1, -1) end

    frame.mobText = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    frame.mobText:SetPoint("TOP", frame.xpText, "BOTTOM", 0, -1)

    frame:Hide()
    table.insert(XP_FLOATING_FRAMES, frame)
    return frame
end

XP_FLOATING_FRAMES.AcquireFrame = function()
    for _, frame in ipairs(XP_FLOATING_FRAMES) do
        if not frame.xpActive then
            return frame
        end
    end
    return XP_FLOATING_FRAMES.CreateFrame()
end

local function ShowFloatingPrestigeXP(amount, creatureName, targetUnit, targetGUID)
    if not UIParent or not CreateFrame then return end
    local settings = GetNotificationSettings()
    if not settings.showFloatingXP then return end

    local activeCount = 0
    local usedSlots = {}
    for item in pairs(XP_FLOATING_FRAMES.active) do
        if item and item:IsShown() then
            activeCount = activeCount + 1
            if item.xpStackIndex ~= nil then
                usedSlots[item.xpStackIndex] = true
            end
        else
            XP_FLOATING_FRAMES.active[item] = nil
            if item then item.xpActive = false end
        end
    end

    -- OVERLAP preserves the original compact animation. STACK assigns
    -- a free vertical lane to every visible notification.
    local stackMode = settings.xpStackMode or "OVERLAP"
    local stackIndex = activeCount
    if stackMode == "STACK" then
        stackIndex = 0
        while usedSlots[stackIndex] do
            stackIndex = stackIndex + 1
        end
    end
    local stackSpacing = stackMode == "STACK" and math.max(20, math.min(110, tonumber(settings.xpStackSpacing) or 60)) or 34
    local scrollDistance = math.max(20, math.min(180, tonumber(settings.xpTravelDistance) or 72))
    local direction = settings.xpDirection or "UP"
    local sign = direction == "DOWN" and -1 or 1
    local duration = math.max(1, math.min(10, settings.xpDuration or 3))
    local alpha = math.max(0.1, math.min(1, tonumber(settings.xpAlpha) or 1))
    local scale = math.max(0.5, math.min(2, tonumber(settings.xpScale) or 1))
    local fontSize = math.max(10, math.min(40, tonumber(settings.xpFontSize) or 25))
    local outline = settings.xpOutline == false and "" or "OUTLINE"
    local color = GetXPColor(settings)
    local font = XP_FONTS[settings.xpFont] or XP_FONTS[1]
    local x, y = GetXPAnchor(settings)
    local nameplateX, nameplateY
    local useNameplate = settings.xpDisplayMode == "NAMEPLATE"
    if useNameplate then
        local positionCache = _G.ForeverPrestigeNameplatePositionCache
        if positionCache and type(positionCache.GetPositionForTarget) == "function" then
            nameplateX, nameplateY = positionCache.GetPositionForTarget(targetUnit, targetGUID)
        end
        useNameplate = nameplateX ~= nil and nameplateY ~= nil
    end
    local anchorPoint = useNameplate and "BOTTOM" or "CENTER"
    local anchorX = useNameplate and nameplateX or x
    local anchorY = useNameplate and nameplateY or y

    local frame = XP_FLOATING_FRAMES.AcquireFrame()
    frame:SetSize(340, stackMode == "STACK" and 56 or 52)
    frame:SetScale(scale)
    frame:SetAlpha(1)
    frame.xpStackIndex = stackIndex
    frame.xpDisplayMode = useNameplate and "NAMEPLATE" or "FIXED"
    frame.xpAnchorPoint = anchorPoint
    frame.xpAnchorX = anchorX
    frame.xpAnchorY = anchorY
    frame.xpSign = sign
    frame.xpStackSpacing = stackSpacing
    frame.xpScrollDistance = scrollDistance
    frame.xpElapsed = 0
    frame.xpDuration = duration
    frame.xpFadeStart = math.max(0, duration - 0.65)
    frame.xpAlpha = alpha
    frame.xpActive = true
    XP_FLOATING_FRAMES.active[frame] = true

    frame:ClearAllPoints()
    frame:SetPoint(anchorPoint, UIParent, "CENTER",
        anchorX, anchorY + sign * stackIndex * stackSpacing)

    XP_FLOATING_FRAMES.SetFont(frame.xpText, font, fontSize, outline)
    XP_FLOATING_FRAMES.SetFont(frame.mobText, font, math.max(8, math.floor(fontSize * 0.48)), outline)
    frame.xpText:SetText("|c" .. color.hex .. "+" .. tostring(amount) .. " XP|r")
    if creatureName and creatureName ~= "" then
        frame.mobText:SetText("|cffd8c5ed" .. tostring(creatureName) .. "|r")
        frame.mobText:Show()
    else
        frame.mobText:SetText("")
        frame.mobText:Hide()
    end

    frame:SetScript("OnUpdate", XP_FLOATING_FRAMES.UpdateFrame)
    frame:Show()
end

local function ShowAchievementCelebration(achievement)
    if not UIParent or not CreateFrame or not achievement then return end
    local settings = GetNotificationSettings()
    if not settings.showAchievementToast then return end

    local frame = CreateFrame("Frame", nil, UIParent)
    frame:SetFrameStrata("DIALOG")
    frame:SetFrameLevel(80)
    frame:SetSize(410, 112)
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
    bg:SetVertexColor(0.012, 0.012, 0.016, tonumber(settings.toastBgA) or 0.97)
    bg:SetAllPoints(frame)

    local shadow = frame:CreateTexture(nil, "BORDER")
    shadow:SetTexture("Interface\\Buttons\\WHITE8X8")
    shadow:SetVertexColor(0, 0, 0, 0.55)
    shadow:SetPoint("TOPLEFT", frame, "TOPLEFT", -3, 3)
    shadow:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 3, -3)

    local borderR = tonumber(settings.toastBorderR) or 0.78
    local borderG = tonumber(settings.toastBorderG) or 0.58
    local borderB = tonumber(settings.toastBorderB) or 0.24
    local borderA = tonumber(settings.toastBorderA) or 1
    local borderSize = math.max(1, math.min(8, tonumber(settings.toastBorderSize) or 2))
    local function Edge(pointA, pointB, width, height, layer)
        local edge = frame:CreateTexture(nil, layer or "OVERLAY")
        edge:SetTexture("Interface\\Buttons\\WHITE8X8")
        edge:SetVertexColor(borderR, borderG, borderB, borderA)
        edge:SetPoint(pointA, frame, pointA, 0, 0)
        edge:SetPoint(pointB, frame, pointB, 0, 0)
        if width then edge:SetWidth(width) end
        if height then edge:SetHeight(height) end
        return edge
    end
    Edge("TOPLEFT", "TOPRIGHT", nil, borderSize)
    Edge("BOTTOMLEFT", "BOTTOMRIGHT", nil, borderSize)
    Edge("TOPLEFT", "BOTTOMLEFT", borderSize, nil)
    Edge("TOPRIGHT", "BOTTOMRIGHT", borderSize, nil)

    local accent = frame:CreateTexture(nil, "ARTWORK")
    accent:SetTexture("Interface\\Buttons\\WHITE8X8")
    accent:SetVertexColor(1, 0.72, 0.22, 0.95)
    accent:SetPoint("TOPLEFT", frame, "TOPLEFT", borderSize, -borderSize)
    accent:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -borderSize, -borderSize)
    accent:SetHeight(2)

    local iconPlate = frame:CreateTexture(nil, "ARTWORK")
    iconPlate:SetTexture("Interface\\Buttons\\WHITE8X8")
    iconPlate:SetVertexColor(0.16, 0.12, 0.055, 1)
    iconPlate:SetSize(66, 66)
    iconPlate:SetPoint("LEFT", frame, "LEFT", 13, -2)

    local icon = frame:CreateTexture(nil, "OVERLAY")
    icon:SetTexture(achievement.icon or "Interface\\Icons\\INV_Misc_Note_01")
    icon:SetSize(54, 54)
    icon:SetPoint("CENTER", iconPlate, "CENTER", 0, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local toastFont = XP_FONTS[tonumber(settings.toastFont) or 1] or XP_FONTS[1]
    local toastFontSize = math.max(9, math.min(24, tonumber(settings.toastFontSize) or 13))
    local heading = frame:CreateFontString(nil, "OVERLAY")
    heading:SetPoint("TOPLEFT", iconPlate, "TOPRIGHT", 13, -8)
    heading:SetWidth(300)
    heading:SetJustifyH("LEFT")
    heading:SetFont(toastFont.path, toastFontSize, "OUTLINE")
    heading:SetText("ACHIEVEMENT UNLOCKED")
    heading:SetTextColor(tonumber(settings.toastTitleR) or 1, tonumber(settings.toastTitleG) or 0.83,
        tonumber(settings.toastTitleB) or 0.31, tonumber(settings.toastTitleA) or 1)

    local name = frame:CreateFontString(nil, "OVERLAY")
    name:SetPoint("TOPLEFT", heading, "BOTTOMLEFT", 0, -7)
    name:SetWidth(300)
    name:SetJustifyH("LEFT")
    name:SetFont(toastFont.path, toastFontSize + 2, "OUTLINE")
    name:SetText(achievement.name or "Achievement")
    name:SetTextColor(tonumber(settings.toastTextR) or 0.94, tonumber(settings.toastTextG) or 0.92,
        tonumber(settings.toastTextB) or 0.86, tonumber(settings.toastTextA) or 1)

    local rewardXP = math.max(1, math.floor((tonumber(achievement.reward) or 0) * 0.1))
    local reward = frame:CreateFontString(nil, "OVERLAY")
    reward:SetPoint("BOTTOMLEFT", iconPlate, "BOTTOMRIGHT", 13, 8)
    reward:SetWidth(300)
    reward:SetJustifyH("LEFT")
    reward:SetFont(toastFont.path, math.max(8, toastFontSize - 2), "OUTLINE")
    reward:SetText("+" .. tostring(rewardXP) .. " Prestige XP")
    reward:SetTextColor(0.65, 0.88, 0.62, 1)

    local elapsed = 0
    local toastDuration = math.max(2, math.min(12, tonumber(settings.toastDuration) or 4.1))
    local toastAlpha = math.max(0.1, math.min(1, tonumber(settings.toastAlpha) or 1))
    local fadeStart = math.max(0.5, toastDuration - 0.7)
    frame:SetAlpha(0)
    frame:SetScript("OnUpdate", function(self, delta)
        elapsed = elapsed + delta
        local alpha = 1
        if elapsed < 0.25 then
            alpha = elapsed / 0.25
        elseif elapsed > fadeStart then
            alpha = math.max(0, 1 - (elapsed - fadeStart) / math.max(0.01, toastDuration - fadeStart))
        end
        self:SetAlpha(alpha * toastAlpha)
        if elapsed >= toastDuration then
            self:SetScript("OnUpdate", nil)
            self:Hide()
        end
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
local HUDColor
local IsSecretValue
local PRESTIGE_FRAME_PATH = "Interface\\AddOns\\ForeverPrestige\\Textures\\PrestigeFrame"
local PRESTIGE_FRAME_SIZE = 160   -- texture size; the transparent center is exactly half of it
local PRESTIGE_DISC_SIZE = 84     -- black disc, slightly larger than the 80px hole so it tucks under the rim

-- frame = number of Textures\PrestigeFrame<N>.tga (1 bronze, 2 silver, 3 gold, 4 blue wings,
-- 5 purple wings, 6 red-gold, 7 blue-gold wings, 8 gold wings). Level 0 reuses the bronze frame greyed out.
local PRESTIGE_HUD_TIERS = {
    { level = 0, name = "UNRANKED", r = 0.48, g = 0.43, b = 0.35, frame = 1, locked = true },
    { level = 1, name = "INITIATE", r = 0.72, g = 0.43, b = 0.22, frame = 1 },
    { level = 10, name = "RISING STAR", r = 0.68, g = 0.77, b = 0.88, frame = 2 },
    { level = 50, name = "VETERAN", r = 1.00, g = 0.72, b = 0.25, frame = 3 },
    { level = 100, name = "CHAMPION", r = 0.24, g = 0.82, b = 0.55, frame = 4 },
    { level = 250, name = "ELITE", r = 0.65, g = 0.38, b = 0.88, frame = 5 },
    { level = 500, name = "MASTER", r = 0.30, g = 0.58, b = 1.00, frame = 6 },
    { level = 750, name = "GRANDMASTER", r = 0.45, g = 0.72, b = 0.95, frame = 6 },
    { level = 1000, name = "LEGEND", r = 0.72, g = 0.43, b = 1.00, frame = 7 },
    { level = 1250, name = "MYTHIC", r = 0.86, g = 0.65, b = 0.95, frame = 7 },
    { level = 1500, name = "ASCENDANT", r = 1.00, g = 0.86, b = 0.48, frame = 8 },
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

local function ApplyPrestigeHUDFrame(levelFrame, prestigeLevel, settings)
    if not levelFrame or not levelFrame.ring then return end
    local tier = GetPrestigeHUDTier(prestigeLevel)
    levelFrame.ring:SetTexture(PRESTIGE_FRAME_PATH .. tostring(tier.frame or 1))
    if levelFrame.ring.SetDesaturated then
        levelFrame.ring:SetDesaturated(tier.locked and true or false)
    end
    -- Apply the user tint after selecting the milestone artwork. Previously
    -- the artwork helper reset the tint to grey/white on every refresh, which
    -- made the Frame tint control appear to do nothing at some ranks.
    local r, g, b, a = HUDColor(settings or {}, "prestigeLevelFrameTint", 1, 1, 1, 1)
    if tier.locked then
        r, g, b = r * 0.62, g * 0.62, b * 0.62
    end
    levelFrame.ring:SetVertexColor(r, g, b, a)
end

local function ApplyPrestigeHUDFont(fontString, fontIndex, size, outline)
    if not fontString or type(fontString.SetFont) ~= "function" then return false end
    local font = XP_FONTS[tonumber(fontIndex) or 1] or XP_FONTS[1]
    if type(font) ~= "table" or type(font.path) ~= "string" then return false end
    local ok = pcall(fontString.SetFont, fontString, font.path, size,
        outline == false and "" or "OUTLINE")
    return ok
end

-- HUD appearance options added by the settings UI. Every key falls back to the
-- original look, so existing characters keep their current HUD until changed.
local function HUDOption(settings, key, default)
    local value = settings[key]
    if value == nil then return default end
    return value
end

HUDColor = function(settings, key, r, g, b, a)
    return HUDOption(settings, key .. "R", r), HUDOption(settings, key .. "G", g),
        HUDOption(settings, key .. "B", b), HUDOption(settings, key .. "A", a or 1)
end

local function ApplyPrestigeBarBorder(bar, size, r, g, b, a)
    if not bar.edges then return end
    size = math.max(0, size)
    for name, edge in pairs(bar.edges) do
        if size <= 0 then
            edge:Hide()
        else
            edge:ClearAllPoints()
            edge:SetVertexColor(r, g, b, a)
            if name == "top" then
                edge:SetPoint("BOTTOMLEFT", bar, "TOPLEFT", -size, 0)
                edge:SetPoint("BOTTOMRIGHT", bar, "TOPRIGHT", size, 0)
                edge:SetHeight(size)
            elseif name == "bottom" then
                edge:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", -size, 0)
                edge:SetPoint("TOPRIGHT", bar, "BOTTOMRIGHT", size, 0)
                edge:SetHeight(size)
            elseif name == "left" then
                edge:SetPoint("TOPRIGHT", bar, "TOPLEFT", 0, 0)
                edge:SetPoint("BOTTOMRIGHT", bar, "BOTTOMLEFT", 0, 0)
                edge:SetWidth(size)
            else
                edge:SetPoint("TOPLEFT", bar, "TOPRIGHT", 0, 0)
                edge:SetPoint("BOTTOMLEFT", bar, "BOTTOMRIGHT", 0, 0)
                edge:SetWidth(size)
            end
            edge:Show()
        end
    end
end

-- Keep the level number centered inside the black disc: shrink the font for long numbers.
local function FitPrestigeLevelText(fontString, fontIndex, baseSize, outline, discSize)
    if not fontString or type(fontString.GetStringWidth) ~= "function" then return end
    local maxWidth = math.max(30, (tonumber(discSize) or PRESTIGE_DISC_SIZE) - 16)
    if not ApplyPrestigeHUDFont(fontString, fontIndex, baseSize, outline) then return end
    local widthOK, width = pcall(fontString.GetStringWidth, fontString)
    if not widthOK or IsSecretValue(width) then return end
    width = tonumber(width) or 0
    if width > maxWidth and width > 0 then
        ApplyPrestigeHUDFont(fontString, fontIndex,
            math.max(9, math.floor(baseSize * maxWidth / width)), outline)
    end
end

local function UpdatePrestigeHUD(progressOnly)
    if not PRESTIGE_HUD.bar then return end
    local level = tonumber(ForeverPrestigeDB.prestigeLevel) or 0
    local current = tonumber(ForeverPrestigeDB.currentXP) or 0
    local required = math.max(1, GetRequiredXP(level + 1))
    local progress = math.min(current / required, 1)

    local bar = PRESTIGE_HUD.bar
    bar:SetMinMaxValues(0, required)
    bar:SetValue(math.min(current, required))
    bar.value:SetText(FormatNumber(current) .. " / " .. FormatNumber(required) .. " XP")
    bar.percent:SetText(math.floor(progress * 100) .. "%")

    local levelFrame = PRESTIGE_HUD.level
    if levelFrame then levelFrame.number:SetText(FormatNumber(level)) end
    if progressOnly then return end

    local settings = GetNotificationSettings()
    -- Bar fill: custom color if the player picked one, otherwise the preset.
    local preset = GetPrestigeHUDColor(settings.prestigeBarColor)
    bar:SetStatusBarColor(
        HUDOption(settings, "prestigeBarFillR", preset.r),
        HUDOption(settings, "prestigeBarFillG", preset.g),
        HUDOption(settings, "prestigeBarFillB", preset.b), 1)
    bar.inset:SetVertexColor(HUDColor(settings, "prestigeBarBg", 0.045, 0.05, 0.062, 1))
    ApplyPrestigeBarBorder(bar, HUDOption(settings, "prestigeBarBorderSize", 2),
        HUDColor(settings, "prestigeBarBorder", 0.012, 0.016, 0.024, 0.94))
    if HUDOption(settings, "prestigeBarHighlight", true) then bar.topLine:Show() else bar.topLine:Hide() end
    bar:SetAlpha(HUDOption(settings, "prestigeBarAlpha", 1))

    local textSize = HUDOption(settings, "prestigeBarFontSize", 11)
    local outline = HUDOption(settings, "prestigeBarOutline", true)
    local tr, tg, tb = HUDColor(settings, "prestigeBarText", 0.96, 0.91, 0.78, 1)
    bar.value:SetTextColor(tr, tg, tb)
    bar.percent:SetTextColor(HUDOption(settings, "prestigeBarPercentR", 1), HUDOption(settings, "prestigeBarPercentG", 0.82),
        HUDOption(settings, "prestigeBarPercentB", 0.42))
    ApplyPrestigeHUDFont(bar.value, settings.prestigeBarFont, textSize, outline)
    ApplyPrestigeHUDFont(bar.percent, settings.prestigeBarFont, textSize, outline)
    if HUDOption(settings, "prestigeBarShowValue", true) then bar.value:Show() else bar.value:Hide() end
    if HUDOption(settings, "prestigeBarShowPercent", true) then bar.percent:Show() else bar.percent:Hide() end

    bar:SetSize(settings.prestigeBarWidth or 320, settings.prestigeBarHeight or 18)
    bar:SetScale(settings.prestigeBarScale or 1)
    if settings.showPrestigeXPBar then bar:Show() else bar:Hide() end
    if not levelFrame then return end

    local tier = GetPrestigeHUDTier(level)
    if HUDOption(settings, "prestigeLevelTextTier", false) then
        levelFrame.number:SetTextColor(tier.r, tier.g, tier.b, 1)
    else
        local nr, ng, nb = HUDColor(settings, "prestigeLevelText", 1, 1, 1, 1)
        levelFrame.number:SetTextColor(nr, ng, nb, 1)
    end
    local discSize = math.max(52, math.min(112, tonumber(settings.prestigeLevelDiscSize) or PRESTIGE_DISC_SIZE))
    local frameSize = math.max(112, math.min(220, tonumber(settings.prestigeLevelFrameSize) or PRESTIGE_FRAME_SIZE))
    levelFrame.background:SetSize(discSize, discSize)
    levelFrame.ring:SetSize(frameSize, frameSize)
    -- Anchor the number to the actual center disc, not the outer HUD frame.
    -- This keeps the text centered even when the decorative frame is larger.
    local numberOffsetX = math.max(-40, math.min(40, tonumber(settings.prestigeLevelNumberOffsetX) or 0))
    local numberOffsetY = math.max(-40, math.min(40, tonumber(settings.prestigeLevelNumberOffsetY) or 0))
    levelFrame.number:ClearAllPoints()
    levelFrame.number:SetPoint("CENTER", levelFrame.background, "CENTER", numberOffsetX, numberOffsetY)
    FitPrestigeLevelText(levelFrame.number, settings.prestigeLevelFont,
        HUDOption(settings, "prestigeLevelFontSize", 25), HUDOption(settings, "prestigeLevelOutline", true), discSize)
    local nr, ng, nb, na = HUDColor(settings, "prestigeLevelText", 1, 1, 1, 1)
    if HUDOption(settings, "prestigeLevelTextTier", false) then
        levelFrame.number:SetTextColor(tier.r, tier.g, tier.b, HUDOption(settings, "prestigeLevelNumberAlpha", 1))
    else
        levelFrame.number:SetTextColor(nr, ng, nb, HUDOption(settings, "prestigeLevelNumberAlpha", na))
    end
    levelFrame.background:SetVertexColor(HUDColor(settings, "prestigeLevelBg", 0.015, 0.015, 0.018, 1))
    ApplyPrestigeHUDFrame(levelFrame, level, settings)
    levelFrame.ring:SetAlpha(HUDOption(settings, "prestigeLevelFrameAlpha", 1))
    if HUDOption(settings, "prestigeLevelShowRank", false) then
        levelFrame.rank:SetText(tier.name)
        local rr, rg, rb, ra = HUDColor(settings, "prestigeLevelRankText", tier.r, tier.g, tier.b, 1)
        levelFrame.rank:SetTextColor(rr, rg, rb, ra)
        ApplyPrestigeHUDFont(levelFrame.rank, settings.prestigeLevelRankFont or settings.prestigeLevelFont,
            HUDOption(settings, "prestigeLevelRankFontSize", 10), HUDOption(settings, "prestigeLevelRankOutline", true))
        levelFrame.rank:Show()
    else
        levelFrame.rank:Hide()
    end

    PRESTIGE_HUD.level:SetScale(settings.prestigeLevelScale or 1)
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

        -- Border: four edge textures outside the bar, thickness/color from settings.
        bar.edges = {}
        local function Edge(name, p1, p2, width, height)
            local edge = bar:CreateTexture(nil, "BACKGROUND")
            edge:SetTexture("Interface\\Buttons\\WHITE8X8")
            edge:SetVertexColor(0.012, 0.016, 0.024, 0.94)
            edge:SetPoint(p1[1], bar, p1[2], p1[3], p1[4])
            edge:SetPoint(p2[1], bar, p2[2], p2[3], p2[4])
            if width then edge:SetWidth(width) end
            if height then edge:SetHeight(height) end
            bar.edges[name] = edge
        end
        Edge("top", { "BOTTOMLEFT", "TOPLEFT", -2, 0 }, { "BOTTOMRIGHT", "TOPRIGHT", 2, 0 }, nil, 2)
        Edge("bottom", { "TOPLEFT", "BOTTOMLEFT", -2, 0 }, { "TOPRIGHT", "BOTTOMRIGHT", 2, 0 }, nil, 2)
        Edge("left", { "TOPRIGHT", "TOPLEFT", 0, 0 }, { "BOTTOMRIGHT", "BOTTOMLEFT", 0, 0 }, 2, nil)
        Edge("right", { "TOPLEFT", "TOPRIGHT", 0, 0 }, { "BOTTOMLEFT", "BOTTOMRIGHT", 0, 0 }, 2, nil)

        local inset = bar:CreateTexture(nil, "BORDER")
        inset:SetTexture("Interface\\Buttons\\WHITE8X8")
        inset:SetVertexColor(0.045, 0.05, 0.062, 1)
        inset:SetAllPoints(bar)
        bar.inset = inset

        local topLine = bar:CreateTexture(nil, "ARTWORK")
        topLine:SetTexture("Interface\\Buttons\\WHITE8X8")
        topLine:SetVertexColor(1, 0.84, 0.52, 0.65)
        topLine:SetPoint("TOPLEFT", bar, "TOPLEFT", 0, 0)
        topLine:SetPoint("TOPRIGHT", bar, "TOPRIGHT", 0, 0)
        topLine:SetHeight(1)
        bar.topLine = topLine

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

        -- Black disc in the middle; the tier frame (Textures\\PrestigeFrame<N>.tga) is drawn
        -- above it with a transparent center, and the level number sits on top of both.
        level.background = level:CreateTexture(nil, "BACKGROUND")
        level.background:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
        level.background:SetVertexColor(0.015, 0.015, 0.018, 1)
        level.background:SetSize(PRESTIGE_DISC_SIZE, PRESTIGE_DISC_SIZE)
        level.background:SetPoint("CENTER", level, "CENTER", 0, 0)

        level.ring = level:CreateTexture(nil, "ARTWORK")
        level.ring:SetTexture(PRESTIGE_FRAME_PATH .. "1")
        level.ring:SetSize(PRESTIGE_FRAME_SIZE, PRESTIGE_FRAME_SIZE)
        level.ring:SetPoint("CENTER", level, "CENTER", 0, 0)

        level.rank = level:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        level.rank:SetPoint("TOP", level.ring, "BOTTOM", 0, 8)
        level.rank:Hide()

        level.number = level:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        level.number:SetPoint("CENTER", level.background, "CENTER", 0, 0)
        if type(level.number.SetJustifyH) == "function" then level.number:SetJustifyH("CENTER") end
        if type(level.number.SetJustifyV) == "function" then level.number:SetJustifyV("MIDDLE") end
        if type(level.number.SetTextColor) == "function" then level.number:SetTextColor(1, 1, 1, 1) end
        if type(level.number.SetShadowColor) == "function" then level.number:SetShadowColor(0, 0, 0, 1) end
        if type(level.number.SetShadowOffset) == "function" then level.number:SetShadowOffset(1, -1) end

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
    PRESTIGE_HUD.bar:SetPoint(
        settings.prestigeBarPoint or "CENTER", UIParent, settings.prestigeBarRelativePoint or "CENTER",
        settings.prestigeBarX, settings.prestigeBarY)
    PRESTIGE_HUD.level:ClearAllPoints()
    if settings.prestigeLevelAttachToPlayerFrame and _G.PlayerFrame then
        PRESTIGE_HUD.level:SetPoint(
            settings.prestigeLevelAttachPoint or "TOPLEFT", _G.PlayerFrame,
            settings.prestigeLevelAttachRelativePoint or "BOTTOMLEFT",
            settings.prestigeLevelAttachX or 0, settings.prestigeLevelAttachY or -7)
    else
        PRESTIGE_HUD.level:SetPoint(
            settings.prestigeLevelPoint or "CENTER", UIParent,
            settings.prestigeLevelRelativePoint or "CENTER",
            settings.prestigeLevelX, settings.prestigeLevelY)
    end
    UpdatePrestigeHUD()
end

local function SetPrestigeHUDMoveMode(widget, enabled)
    if not widget then return end
    widget.moveMode = enabled and true or false
    widget:EnableMouse(widget.moveMode)
    if widget.moveMode then
        widget:SetMovable(true)
        -- Keep the existing anchor (including PlayerFrame attachment) intact.
        -- StartMoving handles the drag; converting GetCenter() here caused
        -- scale-dependent offsets and sent the HUD to the screen corner.
        -- Keep the movable HUD below the settings window. Raising it to
        -- FULLSCREEN_DIALOG made the transparent HUD frame sit above the
        -- settings panel and intercept the Lock button's mouse click.
        widget:SetFrameStrata("HIGH")
        widget:SetAlpha(0.9)
    else
        widget:StopMovingOrSizing()
        widget:SetFrameStrata("HIGH")
        widget:SetAlpha(1)
    end
end

local function SavePrestigeHUDPosition(widget, keyX, keyY)
    if not widget then return end

    widget:StopMovingOrSizing()
    local point, relativeTo, relativePoint, offsetX, offsetY = widget:GetPoint(1)
    if not point or not relativePoint or offsetX == nil or offsetY == nil then
        SetPrestigeHUDMoveMode(widget, false)
        UpdatePrestigeHUD()
        return
    end

    local settings = GetNotificationSettings()
    if widget == PRESTIGE_HUD.level and relativeTo == _G.PlayerFrame then
        settings.prestigeLevelAttachToPlayerFrame = true
        settings.prestigeLevelAttachPoint = point
        settings.prestigeLevelAttachRelativePoint = relativePoint
        settings.prestigeLevelAttachX = offsetX
        settings.prestigeLevelAttachY = offsetY
    else
        settings[keyX], settings[keyY] = offsetX, offsetY
        if widget == PRESTIGE_HUD.level then
            settings.prestigeLevelAttachToPlayerFrame = false
            settings.prestigeLevelPoint = point
            settings.prestigeLevelRelativePoint = relativePoint
        elseif widget == PRESTIGE_HUD.bar then
            settings.prestigeBarPoint = point
            settings.prestigeBarRelativePoint = relativePoint
        end
        -- Preserve the exact anchor returned by WoW. No screen-coordinate
        -- math or assumptions about effective scale are involved.
        widget:ClearAllPoints()
        widget:SetPoint(point, UIParent, relativePoint, offsetX, offsetY)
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

local function AddXPToProfile(profile, amount, source, skipAchievements, targetName, targetUnit, targetGUID)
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
        local diagnostics = XP_FLOATING_FRAMES.diagnostics
        diagnostics.awards = diagnostics.awards + 1
        diagnostics.totalAwarded = diagnostics.totalAwarded + amount
        diagnostics.lastAmount = amount
        diagnostics.lastSource = tostring(source or "Unknown")
        diagnostics.lastAwardAt = date("%Y-%m-%d %H:%M:%S")

        -- Refresh the bar before optional visual notifications. Any UI error is
        -- isolated so it cannot interrupt persistence or the remaining XP path.
        if RefreshPrestigeUI then
            local hudOK, hudError = pcall(RefreshPrestigeUI, levelsGained == 0)
            if not hudOK then
                diagnostics.hudErrors = diagnostics.hudErrors + 1
                diagnostics.lastHUDError = tostring(hudError)
                if diagnostics.hudErrors == 1 then
                    Print("Prestige HUD update error: " .. tostring(hudError))
                end
            end
        end

        local floatingOK, floatingError =
            pcall(ShowFloatingPrestigeXP, amount, targetName, targetUnit, targetGUID)
        if not floatingOK then
            diagnostics.floatingErrors = diagnostics.floatingErrors + 1
            diagnostics.lastFloatingError = tostring(floatingError)
            if diagnostics.floatingErrors == 1 then
                Print("Floating XP display error: " .. tostring(floatingError))
            end
        end
    end

    if levelsGained > 0 then
        Print("Congratulations! You reached Prestige "
            .. profile.prestigeLevel .. "!")
        if profile == ForeverPrestigeDB then
            pcall(ShowPrestigeLevelUp, profile.prestigeLevel)
        end
    end

    if not skipAchievements and CheckAchievements then
        local achievementsOK, achievementsError = pcall(CheckAchievements, profile)
        if not achievementsOK and profile == ForeverPrestigeDB then
            local diagnostics = XP_FLOATING_FRAMES.diagnostics
            diagnostics.lastHandlerError = "CheckAchievements: " .. tostring(achievementsError)
        end
    end
end

-- =========================================================
-- ACHIEVEMENT SYSTEM
-- =========================================================

local function GetAchievementProgress(profile, achievement)
    if type(profile) ~= "table" or type(achievement) ~= "table" then return 0 end
    local stats = type(profile.stats) == "table" and profile.stats or {}
    if achievement.type == "stat" then
        if achievement.stat == "completedQuests" then
            return profile.completedQuests or 0
        end

        return tonumber(stats[achievement.stat]) or 0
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

local PRESTIGE_ACHIEVEMENT_IDS = {}
for _, achievement in ipairs(ACHIEVEMENTS) do
    if achievement.type == "prestige" then
        PRESTIGE_ACHIEVEMENT_IDS[achievement.id] = true
    end
end

-- Maintain one future milestone ahead of the character. After Prestige 5,000,
-- new achievements are generated every 250 levels with no upper bound.
local function EnsureFuturePrestigeAchievements(profile)
    local level = math.max(0, tonumber(profile.prestigeLevel) or 0)
    local lastTarget = math.max(1750, math.floor((level + 250) / 250) * 250)
    for target = 1750, lastTarget, 250 do
        local id = "PRESTIGE_" .. target
        if not PRESTIGE_ACHIEVEMENT_IDS[id] then
            table.insert(ACHIEVEMENTS, {
                id = id,
                icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
                category = "Prestige",
                name = "Prestige " .. FormatNumber(target),
                description = "Reach Prestige " .. FormatNumber(target) .. ".",
                type = "prestige",
                target = target,
                reward = 5000,
            })
            PRESTIGE_ACHIEVEMENT_IDS[id] = true
        end
    end
end

local function RecordRecentAchievement(profile, achievement)
    profile.recentAchievements = profile.recentAchievements or {}
    for _, entry in ipairs(profile.recentAchievements) do
        if entry.id == achievement.id then return end
    end

    table.insert(profile.recentAchievements, 1, {
        id = achievement.id,
        name = achievement.name,
        category = achievement.category,
        icon = achievement.icon,
        time = date("%Y-%m-%d %H:%M:%S"),
    })
    while #profile.recentAchievements > 20 do
        table.remove(profile.recentAchievements)
    end
end

-- Older addon versions already recorded achievement reward XP in the XP
-- history. Reuse those timestamps once so the new panel is useful immediately.
local function BackfillRecentAchievementHistory(profile)
    profile.recentAchievements = profile.recentAchievements or {}
    if #profile.recentAchievements > 0 then return end

    local byName = {}
    for _, achievement in ipairs(ACHIEVEMENTS) do
        byName[achievement.name] = achievement
    end

    for _, historyEntry in ipairs(profile.history or {}) do
        local earnedName = type(historyEntry.source) == "string"
            and historyEntry.source:match("^Achievement:%s*(.+)$")
        local achievement = earnedName and byName[earnedName]
        if achievement then
            table.insert(profile.recentAchievements, {
                id = achievement.id,
                name = achievement.name,
                category = achievement.category,
                icon = achievement.icon,
                time = historyEntry.time,
            })
            if #profile.recentAchievements >= 20 then break end
        end
    end
end

CheckAchievements = function(profile)
    profile = type(profile) == "table" and profile or {}
    profile.achievements = type(profile.achievements) == "table" and profile.achievements or {}
    profile.stats = type(profile.stats) == "table" and profile.stats or {}
    if type(ForeverPrestigeAccountDB) ~= "table" then ForeverPrestigeAccountDB = {} end
    ForeverPrestigeAccountDB.achievementClaims =
        type(ForeverPrestigeAccountDB.achievementClaims) == "table"
        and ForeverPrestigeAccountDB.achievementClaims or {}
    ForeverPrestigeAccountDB.legacyAchievementIDs =
        type(ForeverPrestigeAccountDB.legacyAchievementIDs) == "table"
        and ForeverPrestigeAccountDB.legacyAchievementIDs or {}
    ForeverPrestigeAccountDB.legacyDungeonCriteria =
        type(ForeverPrestigeAccountDB.legacyDungeonCriteria) == "table"
        and ForeverPrestigeAccountDB.legacyDungeonCriteria or {}
    EnsureFuturePrestigeAchievements(profile)
    EnsureAchievementIcons()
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
                    RecordRecentAchievement(profile, achievement)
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

                    local achievementXP = math.max(1, math.floor((tonumber(achievement.reward) or 0) * 0.1))
                    Print("Reward: " .. achievementXP
                        .. " Prestige XP.")

                    AddXPToProfile(
                        profile,
                        achievementXP,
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
        meta.icon = "Interface\\Icons\\INV_Misc_Book_09"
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
                                icon = parentIcon or "Interface\\Icons\\INV_Misc_Key_03",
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

-- Resolve a completed Quest ID into one exclusive quest subtype using the
-- metadata APIs exposed by the WoW Forever 1.60.1 client. Unknown metadata is
-- deliberately left unclassified rather than guessed from quest names or IDs.
local function GetQuestClassification(questID)
    local tagInfo
    if type(C_QuestLog) == "table"
        and type(C_QuestLog.GetQuestTagInfo) == "function" then
        local ok, result = pcall(C_QuestLog.GetQuestTagInfo, questID)
        if ok and type(result) == "table" then tagInfo = result end
    end

    local questTags = type(Enum) == "table" and Enum.QuestTag or nil
    local tagID = tagInfo and tonumber(tagInfo.tagID)
    if tagID and type(questTags) == "table" then
        local tagMap = {
            { "Raid10", "questRaid" },
            { "Raid25", "questRaid" },
            { "Raid", "questRaid" },
            { "Dungeon", "questDungeon" },
            { "PvP", "questPvP" },
            { "Group", "questGroup" },
            { "Heroic", "questHeroic" },
            { "Legendary", "questLegendary" },
        }
        for _, entry in ipairs(tagMap) do
            local enumValue = questTags[entry[1]]
            if enumValue ~= nil and tagID == enumValue then
                return entry[2]
            end
        end
    end

    if tagInfo and tonumber(tagInfo.tradeskillLineID)
        and tonumber(tagInfo.tradeskillLineID) > 0 then
        return "questProfession"
    end

    local questType
    if type(C_QuestLog) == "table"
        and type(C_QuestLog.GetQuestType) == "function" then
        local ok, result = pcall(C_QuestLog.GetQuestType, questID)
        if ok then questType = result end
    end

    local questTypes = type(Enum) == "table" and Enum.QuestTagType or nil
    if questType ~= nil and type(questTypes) == "table" then
        if questType == questTypes.Profession then return "questProfession" end
        if questType == questTypes.Dungeon then return "questDungeon" end
        if questType == questTypes.Raid then return "questRaid" end
        if questType == questTypes.PvP then return "questPvP" end
        if questType == questTypes.Normal then return "questNormal" end
    end

    return nil
end

local function TrackQuestMetadata(profile, questID)
    if not profile or type(profile.stats) ~= "table" then return false end
    questID = tonumber(questID)
    if not questID or questID <= 0 or questID ~= math.floor(questID) then
        return false
    end

    profile.questMetadataIDs = profile.questMetadataIDs or {}
    local questKey = tostring(questID)
    if profile.questMetadataIDs[questKey] then return false end

    local stat = GetQuestClassification(questID)
    if not stat then return false end

    profile.questMetadataIDs[questKey] = stat
    profile.stats[stat] = (tonumber(profile.stats[stat]) or 0) + 1
    return true
end

local QUEST_LOCATION_BY_ID = {}
local QUEST_LOCATION_CATALOG = {}
local QUEST_CONTINENT_CATALOG = {}
local SyncQuestLocations

-- Zone quest achievements are deliberately limited to the two level-60
-- continents. Keep their titles distinct and rooted in each zone's identity.
local CLASSIC_QUEST_CONTINENTS = {
    ["Eastern Kingdoms"] = true,
    ["Kalimdor"] = true,
}

local CLASSIC_ZONE_ACHIEVEMENT_NAMES = {
    ["Dun Morogh"] = "The Frostborn Oath",
    ["Loch Modan"] = "The Loch and the Land",
    ["Redridge Mountains"] = "The Redridge Resistance",
    ["Duskwood"] = "Shadows Over Duskwood",
    ["Elwynn Forest"] = "A Kingdom's Quiet Heart",
    ["Westfall"] = "The Fields of Westfall",
    ["Wetlands"] = "The Marshwardens",
    ["Arathi Highlands"] = "The Arathi Legacy",
    ["Hillsbrad Foothills"] = "The Hillsbrad Reckoning",
    ["Alterac Mountains"] = "The Fallen Kingdom",
    ["Silverpine Forest"] = "The Curse of Silverpine",
    ["Tirisfal Glades"] = "Beneath the Forsaken Banners",
    ["Western Plaguelands"] = "The Blightbound",
    ["Eastern Plaguelands"] = "Hope Beyond the Plague",
    ["The Hinterlands"] = "Eagles Over the Hinterlands",
    ["Searing Gorge"] = "Forged in Searing Gorge",
    ["Burning Steppes"] = "The Emberguard",
    ["Badlands"] = "Dust and Dragonfire",
    ["Swamp of Sorrows"] = "The Sorrowfen Chronicles",
    ["Blasted Lands"] = "The Dark Portal's Shadow",
    ["Deadwind Pass"] = "Secrets of the Deadwind",
    ["Stranglethorn Vale"] = "Secrets Beneath the Canopy",
    ["Durotar"] = "The Red Dust Rebellion",
    ["Mulgore"] = "The Plains Remember",
    ["The Barrens"] = "Where the Great Herds Roam",
    ["Thousand Needles"] = "Beneath a Thousand Spires",
    ["Dustwallow Marsh"] = "Secrets of the Mire",
    ["Tanaris"] = "The Sands of Time",
    ["Feralas"] = "The Emerald Wilds",
    ["Desolace"] = "A Spark in the Wasteland",
    ["Stonetalon Mountains"] = "Echoes in the Stone",
    ["Ashenvale"] = "The War Beneath the Trees",
    ["Darkshore"] = "Beneath the Moonlit Boughs",
    ["Teldrassil"] = "Roots of an Ancient World",
    ["Felwood"] = "Whispers of the Ancient Forest",
    ["Winterspring"] = "The Frozen Frontier",
    ["Silithus"] = "The Shifting Sands",
    ["Un'Goro Crater"] = "The Living Crater",
}

local function IsClassicQuestContinent(continentName)
    return type(continentName) == "string"
        and CLASSIC_QUEST_CONTINENTS[continentName] == true
end

local function GetQuestLocationAchievementName(locationName)
    return CLASSIC_ZONE_ACHIEVEMENT_NAMES[locationName]
        or ("The " .. tostring(locationName) .. " Chronicle")
end

local function HasQuestMaskBit(mask, bitValue)
    mask = tonumber(mask) or 0
    bitValue = tonumber(bitValue) or 0
    if mask <= 0 or bitValue <= 0 then return false end
    return math.floor(mask / bitValue) % 2 >= 1
end

local function GetQuestDatabaseRecord(db, kind, id)
    if type(db) ~= "table" then return nil end
    if type(db.Peek) == "function" then
        local ok, record = pcall(db.Peek, db, kind, id)
        if ok and type(record) == "table" then return record end
    end
    if type(db.Get) == "function" then
        local ok, record = pcall(db.Get, db, kind, id)
        if ok and type(record) == "table" then return record end
    end
    local collection = db[kind]
    if type(collection) == "table" then
        return collection[id] or collection[tostring(id)]
    end
    return nil
end

local function GetQuestLocationMapInfo(mapID)
    if not mapID or type(C_Map) ~= "table"
        or type(C_Map.GetMapInfo) ~= "function" then
        return nil
    end
    local ok, info = pcall(C_Map.GetMapInfo, mapID)
    return ok and type(info) == "table" and info or nil
end

local function ResolveQuestContinent(db, mapID, areaID)
    local currentMapID = tonumber(mapID)
    local visited = {}
    for _ = 1, 12 do
        if not currentMapID or currentMapID <= 0 or visited[currentMapID] then break end
        visited[currentMapID] = true
        local info = GetQuestLocationMapInfo(currentMapID)
        if not info then break end
        if tonumber(info.mapType) == 2 then
            return "MAP_" .. tostring(info.mapID or currentMapID),
                type(info.name) == "string" and info.name or ("Continent " .. tostring(currentMapID))
        end
        currentMapID = tonumber(info.parentMapID)
    end

    local zones = type(db) == "table" and db.zones or nil
    local parent = tonumber(areaID)
    visited = {}
    for _ = 1, 12 do
        local zone = parent and zones and (zones[parent] or zones[tostring(parent)])
        if not parent or parent <= 0 or visited[parent] or type(zone) ~= "table" then break end
        visited[parent] = true
        local nextParent = tonumber(zone.parent)
        if not nextParent or nextParent <= 0 then
            if type(zone.name) == "string" and zone.name ~= "" then
                return "AREA_" .. tostring(parent), zone.name
            end
            break
        end
        parent = nextParent
    end
    return nil, nil
end

local function BuildQuestLocationCatalog(profile)
    QUEST_LOCATION_BY_ID = {}
    QUEST_LOCATION_CATALOG = {}
    QUEST_CONTINENT_CATALOG = {}

    local db = NorgannonDB
    if type(db) ~= "table" or type(db.quests) ~= "table"
        or type(db.RequireSchema) ~= "function" then
        return false
    end
    local schemaOK, supported = pcall(db.RequireSchema, db, 1, 3)
    if not schemaOK or supported ~= true then return false end

    local raceID, classID
    if type(UnitRace) == "function" then
        local ok, _, _, id = pcall(UnitRace, "player")
        if ok then raceID = tonumber(id) end
    end
    if type(UnitClass) == "function" then
        local ok, _, _, id = pcall(UnitClass, "player")
        if ok then classID = tonumber(id) end
    end

    local raceMask = db.enums and db.enums.raceMaskById
        and raceID and tonumber(db.enums.raceMaskById[raceID]
            or db.enums.raceMaskById[tostring(raceID)])
    local classMask = classID and classID > 0 and (2 ^ (classID - 1)) or nil
    local mapLookup = db.maps and db.maps.areaToUiMap

    for rawQuestID in pairs(db.quests) do
        local questID = tonumber(rawQuestID)
        if questID and questID > 0 and questID == math.floor(questID) then
            local quest = GetQuestDatabaseRecord(db, "quests", questID)
            if type(quest) == "table" and quest.hidden ~= true then
                local areaID = tonumber(quest.zoneOrSort)
                local flags = tonumber(quest.flags) or 0
                local specialFlags = tonumber(quest.specialFlags) or 0
                local repeatable = HasQuestMaskBit(flags, 1)
                    or HasQuestMaskBit(specialFlags, 1)
                if not repeatable and type(C_QuestLog) == "table"
                    and type(C_QuestLog.IsRepeatableQuest) == "function" then
                    local repeatableOK, clientRepeatable =
                        pcall(C_QuestLog.IsRepeatableQuest, questID)
                    repeatable = repeatableOK and clientRepeatable == true
                end
                local raceOK = true
                local classOK = true
                local requiredRaces = tonumber(quest.races) or 0
                local requiredClasses = tonumber(quest.classes) or 0
                if requiredRaces > 0 and raceMask then
                    raceOK = HasQuestMaskBit(requiredRaces, raceMask)
                end
                if requiredClasses > 0 and classMask then
                    classOK = HasQuestMaskBit(requiredClasses, classMask)
                end

                if areaID and areaID > 0 and not repeatable and raceOK and classOK then
                    local zone = GetQuestDatabaseRecord(db, "zones", areaID)
                    local mapID = mapLookup and tonumber(
                        mapLookup[areaID] or mapLookup[tostring(areaID)]
                    )
                    if not mapID and type(zone) == "table" then
                        mapID = tonumber(zone.uiMapId)
                    end
                    local mapInfo = GetQuestLocationMapInfo(mapID)
                    local locationKey = mapID and ("MAP_" .. tostring(mapID))
                        or ("AREA_" .. tostring(areaID))
                    local location = QUEST_LOCATION_CATALOG[locationKey]
                    if not location then
                        local zoneName = mapInfo and mapInfo.name
                            or (type(zone) == "table" and zone.name)
                            or ("Zone " .. tostring(areaID))
                        local continentKey, continentName =
                            ResolveQuestContinent(db, mapID, areaID)
                        if IsClassicQuestContinent(continentName) then
                            location = {
                                key = locationKey,
                                name = zoneName,
                                mapID = mapID,
                                areaID = areaID,
                                continentKey = continentKey,
                                continentName = continentName,
                                total = 0,
                            }
                            QUEST_LOCATION_CATALOG[locationKey] = location
                            local continent = QUEST_CONTINENT_CATALOG[continentKey]
                            if not continent then
                                continent = {
                                    key = continentKey,
                                    name = continentName,
                                    total = 0,
                                }
                                QUEST_CONTINENT_CATALOG[continentKey] = continent
                            end
                        end
                    end
                    if location then
                        location.total = location.total + 1
                        QUEST_LOCATION_BY_ID[questID] = locationKey
                        local continent = QUEST_CONTINENT_CATALOG[location.continentKey]
                        if continent then continent.total = continent.total + 1 end
                    end
                end
            end
        end
    end

    if profile then
        profile.questLocationQuestIDs = profile.questLocationQuestIDs or {}
        profile.stats = profile.stats or {}
        for _, location in pairs(QUEST_LOCATION_CATALOG) do
            location.stat = "questLocation_" .. location.key
            profile.stats[location.stat] = tonumber(profile.stats[location.stat]) or 0
            local id = "QUEST_LOCATION_" .. location.key
            local exists = false
            for _, achievement in ipairs(ACHIEVEMENTS) do
                if achievement.id == id then exists = true break end
            end
            if not exists then
                ACHIEVEMENTS[#ACHIEVEMENTS + 1] = {
                    id = id,
                    icon = "Interface\\Icons\\INV_Misc_Map_01",
                    category = "Questing",
                    continent = (QUEST_CONTINENT_CATALOG[location.continentKey or ""] or {}).name,
                    zone = location.name,
                    name = GetQuestLocationAchievementName(location.name),
                    description = "Complete all " .. FormatNumber(location.total)
                        .. " eligible quests in " .. location.name .. ".",
                    type = "stat",
                    stat = location.stat,
                    target = location.total,
                    reward = math.max(10000, math.min(150000, location.total * 1000)),
                }
            end
            if location.continentKey then
                local continent = QUEST_CONTINENT_CATALOG[location.continentKey]
                if continent then
                    continent.stat = "questContinent_" .. continent.key
                    profile.stats[continent.stat] = tonumber(profile.stats[continent.stat]) or 0
                end
            end
        end
        for _, continent in pairs(QUEST_CONTINENT_CATALOG) do
            local id = "QUEST_CONTINENT_" .. continent.key
            local exists = false
            for _, achievement in ipairs(ACHIEVEMENTS) do
                if achievement.id == id then exists = true break end
            end
            if not exists then
                ACHIEVEMENTS[#ACHIEVEMENTS + 1] = {
                    id = id,
                    icon = "Interface\\Icons\\INV_Misc_Book_09",
                    category = "Questing",
                    continent = continent.name,
                    name = "Loremaster of " .. continent.name,
                    description = "Complete all " .. FormatNumber(continent.total)
                        .. " eligible quests across " .. continent.name .. ".",
                    type = "stat",
                    stat = continent.stat,
                    target = continent.total,
                    reward = math.max(50000, math.min(300000, continent.total * 250)),
                }
            end
        end
        local historicalLocationsChanged = SyncQuestLocations(profile)
        if historicalLocationsChanged then
            CheckAchievements(profile)
        end
    end
    return next(QUEST_LOCATION_BY_ID) ~= nil
end

local function TrackQuestLocation(profile, questID)
    if not profile then return false end
    questID = tonumber(questID)
    local locationKey = questID and QUEST_LOCATION_BY_ID[questID]
    if not locationKey then return false end

    profile.questLocationQuestIDs = profile.questLocationQuestIDs or {}
    local questKey = tostring(questID)
    if profile.questLocationQuestIDs[questKey] then return false end
    profile.questLocationQuestIDs[questKey] = true

    local location = QUEST_LOCATION_CATALOG[locationKey]
    if not location then return false end
    profile.stats = profile.stats or {}
    profile.stats[location.stat] = (tonumber(profile.stats[location.stat]) or 0) + 1
    if location.continentKey then
        local continent = QUEST_CONTINENT_CATALOG[location.continentKey]
        if continent and continent.stat then
            profile.stats[continent.stat] = (tonumber(profile.stats[continent.stat]) or 0) + 1
        end
    end
    return true
end

SyncQuestLocations = function(profile)
    if not profile or type(profile.completedQuestIDs) ~= "table" then return false end
    local changed = false
    for questKey in pairs(profile.completedQuestIDs) do
        if TrackQuestLocation(profile, tonumber(questKey)) then changed = true end
    end
    return changed
end

local function TrackRepeatableQuest(profile, questID, countTurnIn)
    if not profile or type(profile.stats) ~= "table"
        or type(C_QuestLog) ~= "table"
        or type(C_QuestLog.IsRepeatableQuest) ~= "function" then
        return false
    end

    questID = tonumber(questID)
    if not questID or questID <= 0 or questID ~= math.floor(questID) then
        return false
    end

    local ok, repeatable = pcall(C_QuestLog.IsRepeatableQuest, questID)
    if not ok or repeatable ~= true then return false end

    profile.repeatableQuestIDs = profile.repeatableQuestIDs or {}
    local questKey = tostring(questID)
    local isNew = not profile.repeatableQuestIDs[questKey]
    if isNew then
        profile.repeatableQuestIDs[questKey] = true
        profile.stats.repeatableQuests = (tonumber(profile.stats.repeatableQuests) or 0) + 1
    end

    -- A newly discovered historical ID proves at least one completed turn-in.
    -- Additional live turn-ins count even when the unique Quest ID was seen before.
    if isNew or countTurnIn then
        profile.stats.repeatableQuestCompletions =
            (tonumber(profile.stats.repeatableQuestCompletions) or 0) + 1
        return true
    end
    return false
end

local function SyncQuestMetadata(profile)
    if not profile or type(profile.completedQuestIDs) ~= "table" then return false end
    local changed = false
    for questKey in pairs(profile.completedQuestIDs) do
        local questID = tonumber(questKey)
        if questID then
            if TrackQuestMetadata(profile, questID) then changed = true end
            if TrackRepeatableQuest(profile, questID, false) then changed = true end
        end
    end
    return changed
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

        if type(questID) == "number" and questID > 0
            and questID == math.floor(questID) then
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
    local metadataChanged = SyncQuestMetadata(profile)
    local locationChanged = SyncQuestLocations(profile)

    if imported > 0 then
        Print("Imported " .. FormatNumber(imported)
            .. " previously completed quests (" .. FormatNumber(total)
            .. " unique quests total).")
    end
    if imported > 0 or countChanged or metadataChanged or locationChanged then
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
    -- Only real, positive integer Quest IDs from the Forever client are valid.
    -- Never create progress from names, nil values, fractions, or placeholders.
    questID = tonumber(questID)
    if not questID or questID <= 0 or questID ~= math.floor(questID) then
        return false
    end

    local questKey = tostring(questID)

    if profile.completedQuestIDs[questKey] then
        if TrackRepeatableQuest(profile, questID, true) then
            CheckAchievements(profile)
        end
        return false
    end

    profile.completedQuestIDs[questKey] = true
    profile.completedQuests = profile.completedQuests + 1
    TrackQuestMetadata(profile, questID)
    TrackQuestLocation(profile, questID)
    TrackRepeatableQuest(profile, questID, true)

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

local function RegisterKill(profile, targetGUID, classification, creatureName, targetUnit)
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
        creatureName or "Unknown creature",
        targetUnit,
        targetGUID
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

IsSecretValue = function(value)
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

NAMEPLATE_GUID_NAME_CACHE.GetUnitForGUID = function(targetGUID)
    if not IsReadableGUID(targetGUID) or type(UnitGUID) ~= "function" then return nil end
    for i = 1, 40 do
        local unit = "nameplate" .. i
        local guidOK, guid = pcall(UnitGUID, unit)
        if guidOK and IsReadableGUID(guid) and guid == targetGUID then return unit end
    end

    local namespace = _G.C_NamePlate
    if type(namespace) == "table" and type(namespace.GetNamePlates) == "function" then
        local listOK, plates = pcall(namespace.GetNamePlates)
        if listOK and type(plates) == "table" and not IsSecretValue(plates) then
            for _, plate in ipairs(plates) do
                local tokenOK, unit = pcall(function() return plate.unitToken end)
                if (not tokenOK or type(unit) ~= "string") and type(plate.GetUnit) == "function" then
                    tokenOK, unit = pcall(plate.GetUnit, plate)
                end
                if tokenOK and type(unit) == "string" and unit:match("^nameplate%d+$") then
                    local guidOK, guid = pcall(UnitGUID, unit)
                    if guidOK and IsReadableGUID(guid) and guid == targetGUID then return unit end
                end
            end
        end
    end
    return nil
end

-- Cache the last screen-space position of every visible plate. Death events
-- can arrive after the client has already hidden/recycled the corresponding
-- nameplate, so resolving its frame only when XP is awarded is too late.
NAMEPLATE_GUID_NAME_CACHE.PositionByGUID = {}
NAMEPLATE_GUID_NAME_CACHE.PositionByUnit = {}
_G.ForeverPrestigeNameplatePositionCache = NAMEPLATE_GUID_NAME_CACHE

NAMEPLATE_GUID_NAME_CACHE.GetScreenPositionForUnit = function(unitToken, suppliedPlate)
    if type(unitToken) ~= "string" or not unitToken:match("^nameplate%d+$") then return nil end
    local namespace = _G.C_NamePlate
    if type(namespace) ~= "table" then return nil end

    local plate = suppliedPlate
    if not plate and type(namespace.GetNamePlateForUnit) == "function" then
        local plateOK, resolvedPlate = pcall(namespace.GetNamePlateForUnit, unitToken)
        if plateOK then plate = resolvedPlate end
    end
    if not plate then return nil end

    local function readAnchor(anchor)
        if not anchor or IsSecretValue(anchor)
            or type(anchor.GetCenter) ~= "function"
            or type(anchor.GetTop) ~= "function"
            or not UIParent or type(UIParent.GetCenter) ~= "function" then
            return nil
        end
        local centerOK, centerX = pcall(anchor.GetCenter, anchor)
        local topOK, top = pcall(anchor.GetTop, anchor)
        local uiOK, uiCenterX, uiCenterY = pcall(UIParent.GetCenter, UIParent)
        if not centerOK or not topOK or not uiOK
            or IsSecretValue(centerX) or IsSecretValue(top)
            or IsSecretValue(uiCenterX) or IsSecretValue(uiCenterY)
            or type(centerX) ~= "number" or type(top) ~= "number"
            or type(uiCenterX) ~= "number" or type(uiCenterY) ~= "number" then
            return nil
        end
        return centerX - uiCenterX, top + 8 - uiCenterY
    end

    -- The UnitFrame child can exist before its geometry is ready. Try the
    -- child first, then the nameplate container itself.
    local unitFrameOK, unitFrame = pcall(function() return plate.UnitFrame end)
    if unitFrameOK and unitFrame then
        local x, y = readAnchor(unitFrame)
        if x ~= nil and y ~= nil then return x, y end
    end
    return readAnchor(plate)
end

NAMEPLATE_GUID_NAME_CACHE.CacheVisiblePositions = function()
    local namespace = _G.C_NamePlate
    if type(namespace) ~= "table" or type(namespace.GetNamePlates) ~= "function" then return end
    local listOK, plates = pcall(namespace.GetNamePlates)
    if not listOK or type(plates) ~= "table" or IsSecretValue(plates) then return end

    local now = GetTime and GetTime() or 0
    for _, plate in ipairs(plates) do
        local tokenOK, unit = pcall(function() return plate.unitToken end)
        if (not tokenOK or type(unit) ~= "string") and type(plate.GetUnit) == "function" then
            tokenOK, unit = pcall(plate.GetUnit, plate)
        end
        if tokenOK and type(unit) == "string" and unit:match("^nameplate%d+$") then
            local x, y = NAMEPLATE_GUID_NAME_CACHE.GetScreenPositionForUnit(unit, plate)
            if x ~= nil and y ~= nil then
                local position = { x = x, y = y, time = now }
                NAMEPLATE_GUID_NAME_CACHE.PositionByUnit[unit] = position
                if type(UnitGUID) == "function" then
                    local guidOK, guid = pcall(UnitGUID, unit)
                    if guidOK and IsReadableGUID(guid) then
                        NAMEPLATE_GUID_NAME_CACHE.PositionByGUID[guid] = position
                    end
                end
            end
        end
    end

    local lastPrune = NAMEPLATE_GUID_NAME_CACHE.lastPositionPrune or 0
    if now - lastPrune >= 5 then
        NAMEPLATE_GUID_NAME_CACHE.lastPositionPrune = now
        for guid, position in pairs(NAMEPLATE_GUID_NAME_CACHE.PositionByGUID) do
            if type(position) ~= "table" or now - (tonumber(position.time) or 0) > 2.5 then
                NAMEPLATE_GUID_NAME_CACHE.PositionByGUID[guid] = nil
            end
        end
    end
end

NAMEPLATE_GUID_NAME_CACHE.GetPositionForTarget = function(unitToken, targetGUID)
    if type(unitToken) == "string" and unitToken:match("^nameplate%d+$") then
        local x, y = NAMEPLATE_GUID_NAME_CACHE.GetScreenPositionForUnit(unitToken)
        if x ~= nil and y ~= nil then return x, y end
    end

    local now = GetTime and GetTime() or 0
    local function readRecent(position)
        if type(position) == "table"
            and type(position.x) == "number" and type(position.y) == "number"
            and now - (tonumber(position.time) or 0) <= 1.25 then
            return position.x, position.y
        end
        return nil
    end

    if IsReadableGUID(targetGUID) then
        local x, y = readRecent(NAMEPLATE_GUID_NAME_CACHE.PositionByGUID[targetGUID])
        if x ~= nil and y ~= nil then return x, y end
        local resolvedUnit = NAMEPLATE_GUID_NAME_CACHE.GetUnitForGUID(targetGUID)
        if resolvedUnit then
            x, y = NAMEPLATE_GUID_NAME_CACHE.GetScreenPositionForUnit(resolvedUnit)
            if x ~= nil and y ~= nil then return x, y end
            x, y = readRecent(NAMEPLATE_GUID_NAME_CACHE.PositionByUnit[resolvedUnit])
            if x ~= nil and y ~= nil then return x, y end
        end
    end

    if type(unitToken) == "string" then
        local x, y = readRecent(NAMEPLATE_GUID_NAME_CACHE.PositionByUnit[unitToken])
        if x ~= nil and y ~= nil then return x, y end
    end
    return nil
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
    AddXPToProfile(ForeverPrestigeDB, reward.xp, "Kill: " .. reward.label, true, creatureName, nameplateUnit, nil)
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
    local nameplateUnit = NAMEPLATE_GUID_NAME_CACHE.GetUnitForGUID(targetGUID)
    if not nameplateUnit and type(unitToken) == "string"
        and unitToken:match("^nameplate%d+$") then
        nameplateUnit = unitToken
    end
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
        classification == "worldboss" and creatureName or nil, nameplateUnit) then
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
-- USER INTERFACE (flat, ElvUI-inspired)
-- =========================================================
-- Everything below is anchor-based so the whole window can be scaled (UI scale)
-- and resized without elements drifting apart.

local OpenPrestigeUI

do
local WHITE = "Interface\\Buttons\\WHITE8X8"
local STANDARD_FONT = _G.STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"

local T = {
    bg = { 0.050, 0.052, 0.062, 0.97 },
    panel = { 0.082, 0.085, 0.100, 1 },
    panelHi = { 0.125, 0.130, 0.152, 1 },
    border = { 0.008, 0.008, 0.012, 1 },
    line = { 0.18, 0.185, 0.21, 1 },
    text = { 0.92, 0.92, 0.94, 1 },
    muted = { 0.56, 0.58, 0.64, 1 },
    green = { 0.30, 0.80, 0.45, 1 },
    accent = { 0.96, 0.73, 0.26, 1 },
}
T.fontPath = STANDARD_FONT

local refreshers = {}
local relayouts = {}
local accentUsers = {}
local textUsers = {}
local fontDelta = 0
local windowAlpha = 0.97
local uiFrame            -- main window
local UI = {}            -- widgets that need refreshing

local function SetShown(object, shown)
    if shown then object:Show() else object:Hide() end
end

local function S() return GetNotificationSettings() end

local function Opt(key, default)
    local value = S()[key]
    if value == nil then return default end
    return value
end

-- ---------------------------------------------------------
-- Primitives
-- ---------------------------------------------------------

local function Tex(parent, layer, color)
    local texture = parent:CreateTexture(nil, layer or "ARTWORK")
    texture:SetTexture(WHITE)
    texture:SetVertexColor(color[1], color[2], color[3], color[4] or 1)
    return texture
end

local function OnAccent(callback)
    accentUsers[#accentUsers + 1] = callback
    callback(T.accent[1], T.accent[2], T.accent[3])
end

local function ApplyAccent(r, g, b)
    T.accent[1], T.accent[2], T.accent[3] = r, g, b
    for _, callback in ipairs(accentUsers) do callback(r, g, b) end
end

local function Text(parent, size, color, justify, layer)
    local fontString = parent:CreateFontString(nil, layer or "OVERLAY")
    fontString:SetFont(T.fontPath, math.max(8, size + fontDelta), "")
    color = color or T.text
    fontString:SetTextColor(color[1], color[2], color[3], color[4] or 1)
    fontString:SetJustifyH(justify or "LEFT")
    textUsers[#textUsers + 1] = { fs = fontString, size = size }
    return fontString
end

local function ApplyFontDelta(delta)
    fontDelta = delta
    for _, item in ipairs(textUsers) do
        item.fs:SetFont(T.fontPath, math.max(8, item.size + fontDelta), "")
    end
end

-- Interface font: index into XP_FONTS, or nothing for the default WoW font.
UI.ApplyUIFont = function(index)
    local font = tonumber(index) and XP_FONTS[tonumber(index)] or nil
    T.fontPath = font and font.path or STANDARD_FONT
    ApplyFontDelta(fontDelta)
end

local function AddBorder(frame, color, size)
    size = size or 1
    local border = {}
    border.top = Tex(frame, "BORDER", color)
    border.top:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    border.top:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    border.top:SetHeight(size)
    border.bottom = Tex(frame, "BORDER", color)
    border.bottom:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 0)
    border.bottom:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
    border.bottom:SetHeight(size)
    border.left = Tex(frame, "BORDER", color)
    border.left:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    border.left:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 0)
    border.left:SetWidth(size)
    border.right = Tex(frame, "BORDER", color)
    border.right:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    border.right:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
    border.right:SetWidth(size)
    frame.borderParts = border
    frame.SetBorderColor = function(self, r, g, b, a)
        for _, part in pairs(self.borderParts) do part:SetVertexColor(r, g, b, a or 1) end
    end
    return border
end

local function Tip(frame, title, body)
    frame:SetScript("OnEnter", function(self)
        if self.OnEnterExtra then self:OnEnterExtra() end
        if GameTooltip and title then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(title, 1, 0.82, 0.42)
            if body then GameTooltip:AddLine(body, 0.85, 0.85, 0.85, true) end
            GameTooltip:Show()
        end
    end)
    frame:SetScript("OnLeave", function(self)
        if self.OnLeaveExtra then self:OnLeaveExtra() end
        if GameTooltip then GameTooltip:Hide() end
    end)
end

local function Button(parent, label, width, height, onClick)
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(width or 100, height or 24)
    button.bg = Tex(button, "BACKGROUND", T.panelHi)
    button.bg:SetAllPoints(button)
    AddBorder(button, T.border, 1)
    button.label = Text(button, 12, T.text, "CENTER")
    button.label:SetPoint("CENTER", button, "CENTER", 0, 0)
    button.label:SetText(label or "")
    button.OnEnterExtra = function(self)
        self:SetBorderColor(T.accent[1], T.accent[2], T.accent[3], 1)
    end
    button.OnLeaveExtra = function(self)
        if self.selected then
            self:SetBorderColor(T.accent[1], T.accent[2], T.accent[3], 1)
        else
            self:SetBorderColor(T.border[1], T.border[2], T.border[3], 1)
        end
    end
    Tip(button)
    button:SetScript("OnClick", function(self, ...)
        if onClick then onClick(self, ...) end
    end)
    button.SetLabel = function(self, value) self.label:SetText(value) end
    return button
end

-- ---------------------------------------------------------
-- Scroll area with a slim custom scrollbar
-- ---------------------------------------------------------

local function ScrollArea(parent)
    local scroll = CreateFrame("ScrollFrame", nil, parent)
    scroll:EnableMouseWheel(true)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(10, 10)
    scroll:SetScrollChild(content)

    local track = Tex(scroll, "BACKGROUND", T.panel)
    track:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 0, 0)
    track:SetPoint("BOTTOMRIGHT", scroll, "BOTTOMRIGHT", 0, 0)
    track:SetWidth(4)
    local thumb = Tex(scroll, "ARTWORK", T.accent)
    thumb:SetWidth(4)
    OnAccent(function(r, g, b) thumb:SetVertexColor(r, g, b, 0.85) end)

    local function UpdateThumb()
        local viewHeight = scroll:GetHeight() or 0
        local range = scroll:GetVerticalScrollRange() or 0
        if range <= 0 or viewHeight <= 0 then
            thumb:Hide()
            track:Hide()
            return
        end
        track:Show()
        thumb:Show()
        local trackHeight = viewHeight
        local thumbHeight = math.max(24, trackHeight * viewHeight / (viewHeight + range))
        local offset = (scroll:GetVerticalScroll() or 0) / range * (trackHeight - thumbHeight)
        thumb:SetHeight(thumbHeight)
        thumb:ClearAllPoints()
        thumb:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 0, -offset)
    end

    scroll:SetScript("OnMouseWheel", function(self, delta)
        local range = self:GetVerticalScrollRange() or 0
        local current = self:GetVerticalScroll() or 0
        self:SetVerticalScroll(math.max(0, math.min(range, current - delta * 48)))
        UpdateThumb()
    end)
    scroll:SetScript("OnVerticalScroll", UpdateThumb)
    scroll:SetScript("OnScrollRangeChanged", UpdateThumb)
    scroll:SetScript("OnSizeChanged", function(self, width)
        content:SetWidth(math.max(50, (width or 50) - 12))
        UpdateThumb()
    end)

    return {
        scroll = scroll,
        content = content,
        Update = UpdateThumb,
        Reset = function() scroll:SetVerticalScroll(0) end,
    }
end

-- ---------------------------------------------------------
-- Pop-up menu (shared by every dropdown)
-- ---------------------------------------------------------

local MENU_ROWS = 10
local ROW_HEIGHT = 24
local menu

local function CloseMenu()
    if menu then
        menu:Hide()
    end
end

local function BuildMenu()
    menu = CreateFrame("Frame", nil, UIParent)
    menu:SetFrameStrata("FULLSCREEN_DIALOG")
    menu:SetFrameLevel((UIParent:GetFrameLevel() or 0) + 120)
    menu:Hide()
    menu.bg = Tex(menu, "BACKGROUND", { 0.045, 0.047, 0.056, 0.99 })
    menu.bg:SetAllPoints(menu)
    AddBorder(menu, T.line, 1)
    menu:EnableMouseWheel(true)
    menu.offset = 0

    menu.rows = {}
    for index = 1, MENU_ROWS do
        local row = CreateFrame("Button", nil, menu)
        row:SetHeight(ROW_HEIGHT)
        row:SetPoint("TOPLEFT", menu, "TOPLEFT", 2, -2 - (index - 1) * ROW_HEIGHT)
        row:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -8, -2 - (index - 1) * ROW_HEIGHT)
        row.hover = Tex(row, "BACKGROUND", T.accent)
        row.hover:SetAllPoints(row)
        row.hover:SetAlpha(0)
        row.label = Text(row, 12, T.text, "LEFT")
        row.label:SetPoint("LEFT", row, "LEFT", 8, 0)
        row.label:SetPoint("RIGHT", row, "RIGHT", -6, 0)
        row.label:SetWordWrap(false)
        row:SetScript("OnEnter", function(self) self.hover:SetAlpha(0.18) end)
        row:SetScript("OnLeave", function(self) self.hover:SetAlpha(0) end)
        row:SetScript("OnClick", function(self)
            local pick = menu.onPick
            local item = self.item
            CloseMenu()
            if pick and item then pick(item) end
        end)
        menu.rows[index] = row
    end

    menu.thumb = Tex(menu, "ARTWORK", T.accent)
    menu.thumb:SetWidth(3)
    OnAccent(function(r, g, b) menu.thumb:SetVertexColor(r, g, b, 0.85) end)

    function menu:Render()
        local items = self.items or {}
        local maxOffset = math.max(0, #items - MENU_ROWS)
        self.offset = math.max(0, math.min(maxOffset, self.offset))
        for index, row in ipairs(self.rows) do
            local item = items[self.offset + index]
            if item then
                row.item = item
                row.label:SetText(item.text or tostring(item.value))
                if item.font then
                    row.label:SetFont(item.font, 13 + fontDelta, "OUTLINE")
                else
                    row.label:SetFont(T.fontPath, 12 + fontDelta, "")
                end
                if item.value == self.selected then
                    row.label:SetTextColor(T.accent[1], T.accent[2], T.accent[3], 1)
                else
                    row.label:SetTextColor(T.text[1], T.text[2], T.text[3], 1)
                end
                row:Show()
            else
                row.item = nil
                row:Hide()
            end
        end
        if maxOffset > 0 then
            local trackHeight = self:GetHeight() - 4
            local thumbHeight = math.max(16, trackHeight * MENU_ROWS / #items)
            self.thumb:SetHeight(thumbHeight)
            self.thumb:ClearAllPoints()
            self.thumb:SetPoint("TOPRIGHT", self, "TOPRIGHT", -2,
                -2 - (self.offset / maxOffset) * (trackHeight - thumbHeight))
            self.thumb:Show()
        else
            self.thumb:Hide()
        end
    end

    menu:SetScript("OnMouseWheel", function(self, delta)
        self.offset = self.offset - delta * 2
        self:Render()
    end)
end

local function OpenMenu(anchor, items, selected, onPick)
    if not menu then BuildMenu() end
    if menu:IsShown() and menu.anchor == anchor then
        CloseMenu()
        return
    end
    menu.anchor = anchor
    menu.items = items
    menu.selected = selected
    menu.onPick = onPick
    local visible = math.min(#items, MENU_ROWS)
    menu:SetHeight(visible * ROW_HEIGHT + 4)
    menu:SetWidth(math.max(160, anchor:GetWidth()))
    menu:SetScale(anchor:GetEffectiveScale() / (UIParent:GetEffectiveScale() or 1))
    menu.offset = 0
    for index, item in ipairs(items) do
        if item.value == selected then
            menu.offset = math.max(0, index - 3)
            break
        end
    end
    menu:ClearAllPoints()
    menu:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -2)
    menu:Render()
    -- The dropdown is the only active overlay. There is deliberately no
    -- fullscreen click-catcher; it must never intercept settings input.
    menu:Show()
end

-- ---------------------------------------------------------
-- Form widgets. Each returns a frame with :Refresh() to re-sync with settings.
-- ---------------------------------------------------------

local function Check(parent, label, get, set, tip)
    local row = CreateFrame("Button", nil, parent)
    row:SetHeight(24)
    row.box = CreateFrame("Frame", nil, row)
    row.box:SetSize(16, 16)
    row.box:SetPoint("LEFT", row, "LEFT", 0, 0)
    row.box.bg = Tex(row.box, "BACKGROUND", T.panelHi)
    row.box.bg:SetAllPoints(row.box)
    AddBorder(row.box, T.border, 1)
    row.fill = Tex(row.box, "ARTWORK", T.accent)
    row.fill:SetPoint("TOPLEFT", row.box, "TOPLEFT", 3, -3)
    row.fill:SetPoint("BOTTOMRIGHT", row.box, "BOTTOMRIGHT", -3, 3)
    OnAccent(function(r, g, b) row.fill:SetVertexColor(r, g, b, 1) end)
    row.text = Text(row, 12, T.text, "LEFT")
    row.text:SetPoint("LEFT", row.box, "RIGHT", 8, 0)
    row.text:SetText(label)
    row.Refresh = function(self)
        if get() then self.fill:Show() else self.fill:Hide() end
    end
    row.OnEnterExtra = function(self)
        self.box:SetBorderColor(T.accent[1], T.accent[2], T.accent[3], 1)
    end
    row.OnLeaveExtra = function(self)
        self.box:SetBorderColor(T.border[1], T.border[2], T.border[3], 1)
    end
    Tip(row, tip and label or nil, tip)
    row:SetScript("OnClick", function(self)
        set(not get())
        self:Refresh()
    end)
    row:Refresh()
    return row
end

local function Slider(parent, label, minValue, maxValue, step, get, set, format)
    local frame = CreateFrame("Frame", nil, parent)
    frame:SetHeight(40)
    frame.label = Text(frame, 12, T.text, "LEFT")
    frame.label:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    frame.label:SetText(label)

    local function Format(value)
        if format then return format(value) end
        if step < 1 then return string.format("%.2f", value) end
        return tostring(math.floor(value + 0.5))
    end

    local slider = CreateFrame("Slider", nil, frame)
    slider:SetOrientation("HORIZONTAL")
    slider:SetHeight(14)
    slider:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -22)
    slider:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -66, -22)
    slider:SetMinMaxValues(minValue, maxValue)
    slider:SetValueStep(step)
    if slider.SetObeyStepOnDrag then slider:SetObeyStepOnDrag(true) end
    local trackBG = Tex(slider, "BACKGROUND", T.panelHi)
    trackBG:SetPoint("LEFT", slider, "LEFT", 0, 0)
    trackBG:SetPoint("RIGHT", slider, "RIGHT", 0, 0)
    trackBG:SetHeight(4)
    local trackFill = Tex(slider, "ARTWORK", T.accent)
    trackFill:SetPoint("LEFT", slider, "LEFT", 0, 0)
    trackFill:SetHeight(4)
    slider:SetThumbTexture(WHITE)
    local thumb = slider:GetThumbTexture()
    thumb:SetSize(8, 14)
    OnAccent(function(r, g, b)
        thumb:SetVertexColor(r, g, b, 1)
        trackFill:SetVertexColor(r, g, b, 0.55)
    end)

    local edit = CreateFrame("EditBox", nil, frame)
    edit:SetSize(58, 20)
    edit:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, -19)
    edit:SetAutoFocus(false)
    edit:SetFont(T.fontPath, 12, "")
    edit:SetJustifyH("CENTER")
    edit:SetTextColor(T.text[1], T.text[2], T.text[3], 1)
    edit.bg = Tex(edit, "BACKGROUND", T.panelHi)
    edit.bg:SetAllPoints(edit)
    AddBorder(edit, T.border, 1)

    local function UpdateFill(value)
        local width = slider:GetWidth() or 0
        local fraction = (value - minValue) / math.max(0.0001, maxValue - minValue)
        trackFill:SetWidth(math.max(1, width * math.max(0, math.min(1, fraction))))
    end

    local function Clamp(value)
        value = math.floor(value / step + 0.5) * step
        return math.max(minValue, math.min(maxValue, value))
    end

    slider:SetScript("OnValueChanged", function(self, value)
        if frame.updating then return end
        value = Clamp(value)
        set(value)
        edit:SetText(Format(value))
        UpdateFill(value)
    end)
    slider:SetScript("OnSizeChanged", function()
        UpdateFill(Clamp(tonumber(get()) or minValue))
    end)
    edit:SetScript("OnEnterPressed", function(self)
        local typed = tonumber(self:GetText())
        if typed then
            typed = Clamp(typed)
            frame.updating = true
            slider:SetValue(typed)
            frame.updating = false
            set(typed)
            UpdateFill(typed)
            self:SetText(Format(typed))
        else
            self:SetText(Format(Clamp(tonumber(get()) or minValue)))
        end
        self:ClearFocus()
    end)
    edit:SetScript("OnEscapePressed", function(self)
        self:SetText(Format(Clamp(tonumber(get()) or minValue)))
        self:ClearFocus()
    end)

    frame.Refresh = function(self)
        local value = Clamp(tonumber(get()) or minValue)
        self.updating = true
        slider:SetValue(value)
        self.updating = false
        edit:SetText(Format(value))
        UpdateFill(value)
    end
    frame:Refresh()
    return frame
end

local function Dropdown(parent, label, getItems, get, set)
    local frame = CreateFrame("Frame", nil, parent)
    frame:SetHeight(46)
    frame.label = Text(frame, 12, T.text, "LEFT")
    frame.label:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    frame.label:SetText(label)

    local button = Button(frame, "", 100, 24, nil)
    button:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -18)
    button:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, -18)
    button.label:ClearAllPoints()
    button.label:SetPoint("LEFT", button, "LEFT", 8, 0)
    button.label:SetPoint("RIGHT", button, "RIGHT", -20, 0)
    button.label:SetJustifyH("LEFT")
    button.label:SetWordWrap(false)
    button.arrow = Text(button, 11, T.muted, "RIGHT")
    button.arrow:SetPoint("RIGHT", button, "RIGHT", -8, 0)
    button.arrow:SetText("v")

    frame.SetEnabled = function(self, enabled)
        enabled = enabled and true or false
        self.enabled = enabled
        button:EnableMouse(enabled)
        button:SetAlpha(enabled and 1 or 0.42)
        local r, g, b = T.text[1], T.text[2], T.text[3]
        if not enabled then r, g, b = T.muted[1], T.muted[2], T.muted[3] end
        self.label:SetTextColor(r, g, b, 1)
        button.label:SetTextColor(r, g, b, 1)
        button.arrow:SetTextColor(T.muted[1], T.muted[2], T.muted[3], 1)
        if not enabled and menu and menu:IsShown() and menu.anchor == button then
            CloseMenu()
        end
    end

    frame.Refresh = function(self)
        local items = getItems()
        local value = get()
        local shown = items[1] and items[1].text or ""
        local fontPath
        for _, item in ipairs(items) do
            if item.value == value then
                shown = item.text
                fontPath = item.font
                break
            end
        end
        button.label:SetText(shown)
        if fontPath then
            button.label:SetFont(fontPath, 12 + fontDelta, "OUTLINE")
        else
            button.label:SetFont(T.fontPath, 12 + fontDelta, "")
        end
    end
    button:SetScript("OnClick", function()
        if frame.enabled == false then return end
        OpenMenu(button, getItems(), get(), function(item)
            set(item.value)
            frame:Refresh()
        end)
    end)
    frame:Refresh()
    return frame
end

local function OpenColorPicker(r, g, b, a, hasAlpha, onChange)
    local picker = ColorPickerFrame
    if not picker or type(onChange) ~= "function" then return end

    -- WoW Forever 1.60.1 uses the legacy ColorPickerFrame callback contract.
    -- SetupColorPickerAndShow is present on some client builds but its callback
    -- behavior differs; using it here caused changes/cancel to stop responding.
    local function Apply()
        if type(picker.GetColorRGB) ~= "function" then return end
        local ok, nr, ng, nb = pcall(picker.GetColorRGB, picker)
        if not ok or type(nr) ~= "number" or type(ng) ~= "number" or type(nb) ~= "number" then
            return
        end

        local na = a or 1
        if hasAlpha then
            if type(picker.GetColorAlpha) == "function" then
                local alphaOK, alpha = pcall(picker.GetColorAlpha, picker)
                if alphaOK and type(alpha) == "number" then na = alpha end
            elseif OpacitySliderFrame and type(OpacitySliderFrame.GetValue) == "function" then
                local alphaOK, opacity = pcall(OpacitySliderFrame.GetValue, OpacitySliderFrame)
                if alphaOK and type(opacity) == "number" then na = 1 - opacity end
            end
        end
        pcall(onChange, nr, ng, nb, na)
    end

    local function Cancel()
        pcall(onChange, r, g, b, a or 1)
        if type(picker.Hide) == "function" then pcall(picker.Hide, picker) end
    end

    pcall(function()
        picker:SetFrameStrata("FULLSCREEN_DIALOG")
        -- Keep the color picker above the addon window and dropdown layer.
        if picker.SetFrameLevel and UIParent and UIParent.GetFrameLevel then
            picker:SetFrameLevel(UIParent:GetFrameLevel() + 140)
        end
        picker:EnableMouse(true)
    end)

    picker.hasOpacity = hasAlpha and true or false
    picker.opacity = 1 - (a or 1)
    picker.previousValues = { r, g, b, a or 1 }
    picker.func = Apply
    picker.opacityFunc = Apply
    picker.cancelFunc = Cancel

    if type(picker.SetColorRGB) == "function" then
        pcall(picker.SetColorRGB, picker, r, g, b)
    end
    if type(picker.Hide) == "function" then pcall(picker.Hide, picker) end
    if type(picker.Show) == "function" then pcall(picker.Show, picker) end
end

local function Swatch(parent, label, get, set, hasAlpha)
    local row = CreateFrame("Button", nil, parent)
    row:SetHeight(24)
    row.box = CreateFrame("Frame", nil, row)
    row.box:SetSize(30, 16)
    row.box:SetPoint("LEFT", row, "LEFT", 0, 0)
    row.box.bg = Tex(row.box, "BACKGROUND", T.panelHi)
    row.box.bg:SetAllPoints(row.box)
    AddBorder(row.box, T.border, 1)
    row.color = Tex(row.box, "ARTWORK", { 1, 1, 1, 1 })
    row.color:SetPoint("TOPLEFT", row.box, "TOPLEFT", 2, -2)
    row.color:SetPoint("BOTTOMRIGHT", row.box, "BOTTOMRIGHT", -2, 2)
    row.text = Text(row, 12, T.text, "LEFT")
    row.text:SetPoint("LEFT", row.box, "RIGHT", 8, 0)
    row.text:SetText(label)
    row.Refresh = function(self)
        local r, g, b, a = get()
        self.color:SetVertexColor(r, g, b, 1)
    end
    row.OnEnterExtra = function(self)
        self.box:SetBorderColor(T.accent[1], T.accent[2], T.accent[3], 1)
    end
    row.OnLeaveExtra = function(self)
        self.box:SetBorderColor(T.border[1], T.border[2], T.border[3], 1)
    end
    Tip(row)
    row:SetScript("OnClick", function(self)
        local r, g, b, a = get()
        OpenColorPicker(r, g, b, a or 1, hasAlpha, function(nr, ng, nb, na)
            set(nr, ng, nb, na)
            self:Refresh()
        end)
    end)
    row:Refresh()
    return row
end

local function Header(parent, label)
    local frame = CreateFrame("Frame", nil, parent)
    frame:SetHeight(26)
    frame.text = Text(frame, 13, T.accent, "LEFT")
    frame.text:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -2)
    frame.text:SetText(string.upper(label))
    OnAccent(function(r, g, b) frame.text:SetTextColor(r, g, b, 1) end)
    frame.line = Tex(frame, "ARTWORK", T.line)
    frame.line:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 2)
    frame.line:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 2)
    frame.line:SetHeight(1)
    return frame
end

local function Note(parent, label)
    local frame = CreateFrame("Frame", nil, parent)
    frame.text = Text(frame, 11, T.muted, "LEFT")
    frame.text:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    frame.text:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    frame.text:SetText(label)
    frame:SetHeight(30)
    return frame
end

-- ---------------------------------------------------------
-- Vertical layout helper for settings panels
-- ---------------------------------------------------------

local function NewPanel(parent)
    local area = ScrollArea(parent)
    area.scroll:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, 0)
    area.scroll:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", 0, 0)
    local L = { area = area, content = area.content, y = -6, widgets = {} }

    function L:Add(widget, height, gap)
        widget:SetPoint("TOPLEFT", self.content, "TOPLEFT", 4, self.y)
        widget:SetPoint("TOPRIGHT", self.content, "TOPRIGHT", -4, self.y)
        local h = height or widget:GetHeight() or 24
        widget:SetHeight(h)
        self.y = self.y - h - (gap or 8)
        self.widgets[#self.widgets + 1] = widget
        return widget
    end

    function L:Row(makeLeft, makeRight, height)
        local row = CreateFrame("Frame", nil, self.content)
        local left = makeLeft(row)
        left:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
        left:SetPoint("TOPRIGHT", row, "TOP", -8, 0)
        local right
        if makeRight then
            right = makeRight(row)
            right:SetPoint("TOPLEFT", row, "TOP", 8, 0)
            right:SetPoint("TOPRIGHT", row, "TOPRIGHT", 0, 0)
        end
        local h = height or math.max(left:GetHeight() or 24, right and right:GetHeight() or 0)
        self:Add(row, h)
        self.widgets[#self.widgets] = nil
        self.widgets[#self.widgets + 1] = left
        if right then self.widgets[#self.widgets + 1] = right end
        return left, right
    end

    function L:Finish()
        self.content:SetHeight(-self.y + 8)
        self.area.Update()
    end

    function L:Refresh()
        for _, widget in ipairs(self.widgets) do
            if widget.Refresh then widget:Refresh() end
        end
    end

    return L
end

-- ---------------------------------------------------------
-- Prestige-specific helpers
-- ---------------------------------------------------------

local function FontItems()
    if not UI.fontsScanned then
        UI.fontsScanned = true
        pcall(XP_FONTS.extend)   -- pick up fonts from addons that loaded after login
    end
    local items = {}
    for index = 1, XP_FONTS.limit or #XP_FONTS do
        local font = XP_FONTS[index]
        if font then items[#items + 1] = { value = index, text = font.name, font = font.path } end
    end
    table.sort(items, function(a, b) return string.lower(a.text) < string.lower(b.text) end)
    return items
end

local function ColorItems()
    local items = {}
    for index, color in ipairs(XP_COLORS) do
        items[#items + 1] = { value = index, text = color.name }
    end
    return items
end

local function SoundItems()
    local items = {}
    for _, option in ipairs(BuildAchievementSoundOptions()) do
        items[#items + 1] = { value = option.key, text = option.label }
    end
    if #items == 0 then
        local soundKitID = type(SOUNDKIT) == "table" and SOUNDKIT.ACHIEVEMENT
        items[1] = {
            value = "ACHIEVEMENT",
            text = soundKitID and ("Achievement (" .. tostring(soundKitID) .. ")") or "Achievement",
        }
    end
    return items
end

local function MoveToggleButton(parent, widgetKey, xKey, yKey, onAfter)
    local function Widget() return PRESTIGE_HUD[widgetKey] end
    local button
    button = Button(parent, "Move", 100, 24, function()
        -- Do not rebuild an existing HUD widget here: CreatePrestigeHUD resets
        -- its anchors from saved settings, which would undo the active drag
        -- immediately before Lock can save the position.
        local widget = Widget()
        if not widget then
            CreatePrestigeHUD()
            widget = Widget()
        end
        if not widget then return end
        if widget.moveMode then
            SavePrestigeHUDPosition(widget, xKey, yKey)
        else
            SetPrestigeHUDMoveMode(widget, true)
            widget:Show()
        end
        if onAfter then onAfter() end
        button:Refresh()
    end)
    button.Refresh = function(self)
        local widget = Widget()
        self:SetLabel((widget and widget.moveMode) and "Lock position" or "Move")
        self.selected = widget and widget.moveMode
        if self.selected then
            self:SetBorderColor(T.accent[1], T.accent[2], T.accent[3], 1)
        else
            self:SetBorderColor(T.border[1], T.border[2], T.border[3], 1)
        end
    end
    button:Refresh()
    return button
end

-- Toast mover (drag the preview, then lock).
local function ToggleToastMover()
    local settings = S()
    local preview = _G.ForeverPrestigePositionPreview
    if not preview then
        preview = CreateFrame("Frame", nil, UIParent)
        _G.ForeverPrestigePositionPreview = preview
        preview:SetFrameStrata("FULLSCREEN_DIALOG")
        preview:SetFrameLevel((UIParent:GetFrameLevel() or 0) + 130)
        preview:SetSize(360, 92)
        preview:SetClampedToScreen(true)
        preview:SetMovable(true)
        preview:EnableMouse(true)
        preview:RegisterForDrag("LeftButton")
        preview.bg = Tex(preview, "BACKGROUND", { 0.04, 0.042, 0.05, 0.96 })
        preview.bg:SetAllPoints(preview)
        AddBorder(preview, T.accent, 1)
        preview.icon = preview:CreateTexture(nil, "ARTWORK")
        preview.icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
        preview.icon:SetSize(54, 54)
        preview.icon:SetPoint("LEFT", preview, "LEFT", 14, 0)
        preview.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        preview.title = Text(preview, 13, T.accent, "LEFT")
        preview.title:SetPoint("TOPLEFT", preview.icon, "TOPRIGHT", 12, -4)
        preview.title:SetText("ACHIEVEMENT UNLOCKED")
        preview.name = Text(preview, 15, T.text, "LEFT")
        preview.name:SetPoint("TOPLEFT", preview.title, "BOTTOMLEFT", 0, -8)
        preview.name:SetText("Drag this window to move it")
        preview.lock = Button(preview, "Lock position", 112, 22, function()
            local x, y = preview:GetCenter()
            local parentX, parentY = UIParent:GetCenter()
            if x and y and parentX and parentY then
                local scale = preview:GetScale() or 1
                S().toastX = x * scale - parentX
                S().toastY = y * scale - parentY
            end
            preview:StopMovingOrSizing()
            preview:Hide()
        end)
        preview.lock:SetPoint("BOTTOMRIGHT", preview, "BOTTOMRIGHT", -8, 8)
        preview:SetScript("OnDragStart", function(self) self:StartMoving() end)
        preview:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
    end
    if preview:IsShown() then
        preview:Hide()
        return
    end
    preview:SetScale(math.max(0.75, math.min(1.5, settings.toastScale or 1)))
    preview:ClearAllPoints()
    preview:SetPoint("CENTER", UIParent, "CENTER", (settings.toastX or 0) / preview:GetScale(), (settings.toastY or 80) / preview:GetScale())
    preview:Show()
end

-- ---------------------------------------------------------
-- Settings panels
-- ---------------------------------------------------------

-- Swatch bound to settings keys <base>R/G/B(/A). `defaults` = { r, g, b, a }.
local function KeySwatch(parent, label, base, defaults, hasAlpha, apply)
    return Swatch(parent, label,
        function()
            local settings = S()
            return Opt(base .. "R", defaults[1]), Opt(base .. "G", defaults[2]),
                Opt(base .. "B", defaults[3]), Opt(base .. "A", defaults[4] or 1)
        end,
        function(r, g, b, a)
            local settings = S()
            settings[base .. "R"], settings[base .. "G"], settings[base .. "B"] = r, g, b
            if hasAlpha then settings[base .. "A"] = a end
            if apply then apply() end
        end, hasAlpha)
end

local function OptionCheck(parent, label, key, default, apply, tip)
    return Check(parent, label,
        function() return Opt(key, default) end,
        function(value) S()[key] = value; if apply then apply() end end, tip)
end

local function OptionSlider(parent, label, key, default, minValue, maxValue, step, apply, format)
    return Slider(parent, label, minValue, maxValue, step,
        function() return Opt(key, default) end,
        function(value) S()[key] = value; if apply then apply() end end, format)
end

local function PercentFormat(value) return math.floor(value * 100 + 0.5) .. "%" end
local function PixelFormat(value) return math.floor(value + 0.5) .. " px" end

local function ResetButton(parent, keys, panelRefresh)
    return Button(parent, "Reset this page", 140, 24, function()
        local settings = S()
        for _, key in ipairs(keys) do settings[key] = nil end
        UpdatePrestigeHUD()
        if panelRefresh then panelRefresh() end
    end)
end

local BAR_KEYS = {
    "showPrestigeXPBar", "prestigeBarX", "prestigeBarY", "prestigeBarWidth", "prestigeBarHeight", "prestigeBarScale",
    "prestigeBarColor", "prestigeBarFillR", "prestigeBarFillG", "prestigeBarFillB", "prestigeBarFillA", "prestigeBarBgR", "prestigeBarBgG",
    "prestigeBarBgB", "prestigeBarBgA", "prestigeBarBorderR", "prestigeBarBorderG", "prestigeBarBorderB",
    "prestigeBarBorderA", "prestigeBarBorderSize", "prestigeBarHighlight", "prestigeBarAlpha", "prestigeBarFont",
    "prestigeBarFontSize", "prestigeBarOutline", "prestigeBarTextR", "prestigeBarTextG", "prestigeBarTextB",
    "prestigeBarPercentR", "prestigeBarPercentG", "prestigeBarPercentB", "prestigeBarShowValue", "prestigeBarShowPercent",
}
local LEVEL_KEYS = {
    "showPrestigeLevelHUD", "prestigeLevelAttachToPlayerFrame", "prestigeLevelX", "prestigeLevelY", "prestigeLevelScale",
    "prestigeLevelNumberOffsetX", "prestigeLevelNumberOffsetY",
    "prestigeLevelFrameSize", "prestigeLevelDiscSize", "prestigeLevelBgR", "prestigeLevelBgG", "prestigeLevelBgB",
    "prestigeLevelBgA", "prestigeLevelFrameAlpha", "prestigeLevelFrameTintR", "prestigeLevelFrameTintG",
    "prestigeLevelFrameTintB", "prestigeLevelFrameTintA", "prestigeLevelShowRank", "prestigeLevelFont",
    "prestigeLevelFontSize", "prestigeLevelOutline", "prestigeLevelTextR", "prestigeLevelTextG", "prestigeLevelTextB",
    "prestigeLevelTextTier", "prestigeLevelNumberAlpha", "prestigeLevelRankFont", "prestigeLevelRankFontSize",
    "prestigeLevelRankOutline", "prestigeLevelRankTextR", "prestigeLevelRankTextG", "prestigeLevelRankTextB",
    "prestigeLevelRankTextA",
}
local FLOATING_KEYS = { "showFloatingXP", "xpFont", "xpFontSize", "xpColor", "xpColorR", "xpColorG", "xpColorB",
    "xpDirection", "xpStackMode", "xpDisplayMode", "xpDuration", "xpAlpha", "xpScale", "xpOutline", "xpStackSpacing", "xpTravelDistance" }
local TOAST_KEYS = { "showAchievementToast", "toastPosition", "toastX", "toastY", "toastScale", "toastDuration",
    "toastAlpha", "toastFont", "toastFontSize", "toastBgR", "toastBgG", "toastBgB", "toastBgA", "toastBorderR",
    "toastBorderG", "toastBorderB", "toastBorderA", "toastBorderSize", "toastTitleR", "toastTitleG", "toastTitleB",
    "toastTitleA", "toastTextR", "toastTextG", "toastTextB", "toastTextA" }

local function BuildGeneralPanel(parent)
    local L = NewPanel(parent)
    L:Add(Header(L.content, "Window"))
    L:Add(Slider(L.content, "UI scale", 0.70, 1.40, 0.05,
        function() return Opt("uiScale", 1) end,
        function(value)
            S().uiScale = value
            if uiFrame then uiFrame:SetScale(value) end
        end,
        function(value) return math.floor(value * 100 + 0.5) .. "%" end))
    L:Add(Slider(L.content, "Window opacity", 0.50, 1.00, 0.05,
        function() return Opt("uiAlpha", 0.97) end,
        function(value)
            S().uiAlpha = value
            windowAlpha = value
            if uiFrame and uiFrame.bg then uiFrame.bg:SetAlpha(value) end
        end,
        function(value) return math.floor(value * 100 + 0.5) .. "%" end))
    L:Add(Slider(L.content, "Interface font size", -2, 4, 1,
        function() return Opt("uiFontDelta", 0) end,
        function(value)
            S().uiFontDelta = value
            ApplyFontDelta(value)
        end,
        function(value) return (value >= 0 and "+" or "") .. math.floor(value + 0.5) end))
    L:Add(Dropdown(L.content, "Interface font",
        function()
            local items = FontItems()
            table.insert(items, 1, { value = 0, text = "Default (WoW)" })
            return items
        end,
        function() return Opt("uiFont", 0) end,
        function(value)
            S().uiFont = value
            UI.ApplyUIFont(value)
        end))
    L:Add(Swatch(L.content, "Accent color",
        function() return T.accent[1], T.accent[2], T.accent[3], 1 end,
        function(r, g, b)
            S().uiAccentR, S().uiAccentG, S().uiAccentB = r, g, b
            ApplyAccent(r, g, b)
        end))
    L:Row(function(p)
        return Button(p, "Reset window", 140, 24, function()
            local settings = S()
            settings.uiScale, settings.uiAlpha, settings.uiFontDelta, settings.uiFont = nil, nil, nil, nil
            settings.uiAccentR, settings.uiAccentG, settings.uiAccentB = nil, nil, nil
            settings.windowW, settings.windowH, settings.windowPoint = nil, nil, nil
            if uiFrame then
                uiFrame:SetScale(1)
                uiFrame:SetSize(700, 560)
                uiFrame:ClearAllPoints()
                uiFrame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
                uiFrame.bg:SetAlpha(0.97)
            end
            UI.ApplyUIFont(0)
            ApplyFontDelta(0)
            ApplyAccent(0.96, 0.73, 0.26)
            L:Refresh()
        end)
    end, nil, 24)

    L:Add(Check(L.content, "Minimap button",
        function() return S().showMinimapButton ~= false end,
        function(value)
            S().showMinimapButton = value
            if UI.UpdateMinimapButton then UI.UpdateMinimapButton() end
        end,
        "Show the ForeverPrestige icon on the minimap. Drag it around the minimap to change its position."))

    L:Add(Header(L.content, "Notifications"))
    L:Add(Check(L.content, "Achievement toast",
        function() return S().showAchievementToast end,
        function(value) S().showAchievementToast = value end,
        "Show the celebration popup when an achievement unlocks."))
    L:Add(Check(L.content, "Floating XP text",
        function() return S().showFloatingXP end,
        function(value) S().showFloatingXP = value end,
        "Show +XP text in the world after earning Prestige XP."))
    L:Add(Check(L.content, "Achievement sound",
        function() return S().playAchievementSound end,
        function(value) S().playAchievementSound = value end))
    L:Add(Check(L.content, "Prestige Level in player tooltips",
        function() return S().showPrestigeLevelTooltip end,
        function(value)
            S().showPrestigeLevelTooltip = value
            if not value and GameTooltip and type(GameTooltip.Hide) == "function" then
                GameTooltip.__foreverPrestigeCurrentUnit = nil
                pcall(GameTooltip.Hide, GameTooltip)
            end
        end,
        "Show Prestige Level when hovering players who also use ForeverPrestige. Disable this if you have trouble clicking or healing through nameplates."))
    L:Add(Note(L.content, "Tip: type /prestige config to open these settings directly."))
    L:Finish()
    return L
end

local function BuildBarPanel(parent)
    local L = NewPanel(parent)
    local function Apply() UpdatePrestigeHUD() end
    L:Add(Header(L.content, "Prestige XP bar"))
    L:Row(function(p)
        return Check(p, "Show XP bar",
            function() return S().showPrestigeXPBar end,
            function(value) S().showPrestigeXPBar = value; UpdatePrestigeHUD() end)
    end, function(p)
        return MoveToggleButton(p, "bar", "prestigeBarX", "prestigeBarY")
    end, 24)
    L:Add(Header(L.content, "Size"))
    L:Row(function(p)
        return Slider(p, "Width", 220, 600, 10,
            function() return S().prestigeBarWidth end,
            function(value) S().prestigeBarWidth = value; UpdatePrestigeHUD() end, PixelFormat)
    end, function(p)
        return Slider(p, "Height", 18, 36, 1,
            function() return S().prestigeBarHeight end,
            function(value) S().prestigeBarHeight = value; UpdatePrestigeHUD() end, PixelFormat)
    end)
    L:Row(function(p)
        return Slider(p, "Scale", 0.65, 1.80, 0.05,
            function() return S().prestigeBarScale end,
            function(value) S().prestigeBarScale = value; UpdatePrestigeHUD() end, PercentFormat)
    end, function(p)
        return OptionSlider(p, "Opacity", "prestigeBarAlpha", 1, 0.2, 1, 0.05, Apply, PercentFormat)
    end)
    L:Add(Header(L.content, "Colors"))
    L:Row(function(p)
        return Dropdown(p, "Fill preset", ColorItems,
            function() return S().prestigeBarColor end,
            function(value)
                local settings = S()
                settings.prestigeBarColor = value
                settings.prestigeBarFillR, settings.prestigeBarFillG, settings.prestigeBarFillB = nil, nil, nil
                UpdatePrestigeHUD()
                if UI.barPanel then UI.barPanel:Refresh() end
            end)
    end, function(p)
        return Swatch(p, "Custom fill color",
            function()
                local settings = S()
                local preset = XP_COLORS[settings.prestigeBarColor] or XP_COLORS[2]
                return Opt("prestigeBarFillR", preset.r), Opt("prestigeBarFillG", preset.g), Opt("prestigeBarFillB", preset.b), 1
            end,
            function(r, g, b)
                local settings = S()
                settings.prestigeBarFillR, settings.prestigeBarFillG, settings.prestigeBarFillB = r, g, b
                UpdatePrestigeHUD()
            end)
    end)
    L:Row(function(p)
        return KeySwatch(p, "Background color & opacity", "prestigeBarBg", { 0.045, 0.05, 0.062, 1 }, true, Apply)
    end, function(p)
        return KeySwatch(p, "Border color & opacity", "prestigeBarBorder", { 0.012, 0.016, 0.024, 0.94 }, true, Apply)
    end, 24)
    L:Row(function(p)
        return OptionSlider(p, "Border thickness", "prestigeBarBorderSize", 2, 0, 6, 1, Apply, PixelFormat)
    end, function(p)
        return OptionCheck(p, "Top highlight line", "prestigeBarHighlight", true, Apply)
    end)
    L:Add(Header(L.content, "Text"))
    L:Row(function(p)
        return OptionCheck(p, "Show XP value", "prestigeBarShowValue", true, Apply)
    end, function(p)
        return OptionCheck(p, "Show percent", "prestigeBarShowPercent", true, Apply)
    end, 24)
    L:Row(function(p)
        return Dropdown(p, "Font", FontItems,
            function() return S().prestigeBarFont end,
            function(value) S().prestigeBarFont = value; UpdatePrestigeHUD() end)
    end, function(p)
        return OptionSlider(p, "Font size", "prestigeBarFontSize", 11, 8, 24, 1, Apply, PixelFormat)
    end)
    L:Row(function(p)
        return KeySwatch(p, "XP text color", "prestigeBarText", { 0.96, 0.91, 0.78, 1 }, false, Apply)
    end, function(p)
        return KeySwatch(p, "Percent color", "prestigeBarPercent", { 1, 0.82, 0.42, 1 }, false, Apply)
    end, 24)
    L:Add(OptionSlider(L.content, "Fill opacity", "prestigeBarFillA", 1, 0.1, 1, 0.05, Apply, PercentFormat))
    L:Add(OptionCheck(L.content, "Text outline", "prestigeBarOutline", true, Apply))
    L:Add(ResetButton(L.content, BAR_KEYS, function() L:Refresh() end), 24)
    L:Finish()
    UI.barPanel = L
    return L
end

local function BuildLevelPanel(parent)
    local L = NewPanel(parent)
    local function Apply() UpdatePrestigeHUD() end
    L:Add(Header(L.content, "Prestige level badge"))
    L:Row(function(p)
        return Check(p, "Show level badge",
            function() return S().showPrestigeLevelHUD end,
            function(value) S().showPrestigeLevelHUD = value; UpdatePrestigeHUD() end)
    end, function(p)
        return MoveToggleButton(p, "level", "prestigeLevelX", "prestigeLevelY", function()
            if UI.levelPanel then UI.levelPanel:Refresh() end
        end)
    end, 24)
    L:Add(Check(L.content, "Attach to the player frame",
        function() return S().prestigeLevelAttachToPlayerFrame end,
        function(value) S().prestigeLevelAttachToPlayerFrame = value; CreatePrestigeHUD() end,
        "Keeps the badge under the player portrait. Moving the badge detaches it."))
    L:Add(Header(L.content, "Badge"))
    L:Row(function(p)
        return Slider(p, "Scale", 0.65, 1.80, 0.05,
            function() return S().prestigeLevelScale end,
            function(value) S().prestigeLevelScale = value; UpdatePrestigeHUD() end, PercentFormat)
    end, function(p)
        return OptionSlider(p, "Frame opacity", "prestigeLevelFrameAlpha", 1, 0.2, 1, 0.05, Apply, PercentFormat)
    end)
    L:Row(function(p)
        return Slider(p, "Frame artwork size", 112, 220, 2, function() return Opt("prestigeLevelFrameSize", 160) end,
            function(value) S().prestigeLevelFrameSize = value; Apply() end, PixelFormat)
    end, function(p)
        return Slider(p, "Center disc size", 52, 112, 2, function() return Opt("prestigeLevelDiscSize", 84) end,
            function(value) S().prestigeLevelDiscSize = value; Apply() end, PixelFormat)
    end)
    L:Row(function(p)
        return KeySwatch(p, "Center color & opacity", "prestigeLevelBg", { 0.015, 0.015, 0.018, 1 }, true, Apply)
    end, function(p)
        return KeySwatch(p, "Frame tint", "prestigeLevelFrameTint", { 1, 1, 1, 1 }, true, Apply)
    end, 24)
    L:Add(Header(L.content, "Number"))
    L:Row(function(p)
        return Dropdown(p, "Font", FontItems,
            function() return S().prestigeLevelFont end,
            function(value) S().prestigeLevelFont = value; UpdatePrestigeHUD() end)
    end, function(p)
        return OptionSlider(p, "Font size", "prestigeLevelFontSize", 25, 10, 40, 1, Apply, PixelFormat)
    end)
    L:Row(function(p)
        return OptionSlider(p, "Number position X", "prestigeLevelNumberOffsetX", 0, -40, 40, 1, Apply, PixelFormat)
    end, function(p)
        return OptionSlider(p, "Number position Y", "prestigeLevelNumberOffsetY", 0, -40, 40, 1, Apply, PixelFormat)
    end)
    L:Row(function(p)
        return KeySwatch(p, "Number color", "prestigeLevelText", { 1, 1, 1, 1 }, false, Apply)
    end, function(p)
        return OptionCheck(p, "Use rank color", "prestigeLevelTextTier", false, Apply,
            "Colors the number with the current rank color instead of the custom color.")
    end, 24)
    L:Row(function(p)
        return OptionSlider(p, "Number opacity", "prestigeLevelNumberAlpha", 1, 0.1, 1, 0.05, Apply, PercentFormat)
    end, function(p) return OptionCheck(p, "Text outline", "prestigeLevelOutline", true, Apply) end)
    L:Add(Header(L.content, "Rank label"))
    L:Add(OptionCheck(L.content, "Show rank name below", "prestigeLevelShowRank", false, Apply))
    L:Row(function(p)
        return Dropdown(p, "Rank font", FontItems, function() return S().prestigeLevelRankFont or S().prestigeLevelFont end,
            function(value) S().prestigeLevelRankFont = value; Apply() end)
    end, function(p)
        return OptionSlider(p, "Rank font size", "prestigeLevelRankFontSize", 10, 8, 20, 1, Apply, PixelFormat)
    end)
    L:Row(function(p)
        return KeySwatch(p, "Rank text color", "prestigeLevelRankText", { 0.9, 0.75, 0.45, 1 }, true, Apply)
    end, function(p)
        return OptionCheck(p, "Rank text outline", "prestigeLevelRankOutline", true, Apply)
    end)
    L:Add(Note(L.content, "Frame artwork changes automatically at Prestige milestones. Frame size scales the supplied artwork; it does not redraw its internal ornament."))
    L:Add(ResetButton(L.content, LEVEL_KEYS, function() L:Refresh() end), 24)
    L:Finish()
    UI.levelPanel = L
    return L
end

local function BuildFloatingPanel(parent)
    local L = NewPanel(parent)
    L:Add(Header(L.content, "Floating XP text"))
    L:Row(function(p)
        return Check(p, "Show floating XP",
            function() return S().showFloatingXP end,
            function(value)
                S().showFloatingXP = value
                if XP_FLOATING_FRAMES.SetNameplatePositionSampling then XP_FLOATING_FRAMES.SetNameplatePositionSampling() end
            end)
    end, function(p)
        return Button(p, "Preview", 100, 24, function()
            local settings = S()
            local wasEnabled = settings.showFloatingXP
            settings.showFloatingXP = true
            if XP_FLOATING_FRAMES.SetNameplatePositionSampling then XP_FLOATING_FRAMES.SetNameplatePositionSampling() end
            local previewUnit
            local previewGUID
            if settings.xpDisplayMode == "NAMEPLATE" and type(UnitGUID) == "function" then
                local guidOK, guid = pcall(UnitGUID, "target")
                if guidOK and IsReadableGUID(guid) then
                    previewGUID = guid
                    previewUnit = NAMEPLATE_GUID_NAME_CACHE.GetUnitForGUID(guid)
                end
            end
            ShowFloatingPrestigeXP(100, "Defias Pillager", previewUnit, previewGUID)
            settings.showFloatingXP = wasEnabled
            if XP_FLOATING_FRAMES.SetNameplatePositionSampling then XP_FLOATING_FRAMES.SetNameplatePositionSampling() end
        end)
    end, 24)
    L:Row(function(p)
        return Dropdown(p, "Font", FontItems,
            function() return S().xpFont end,
            function(value) S().xpFont = value end)
    end, function(p)
        return Dropdown(p, "Direction",
            function() return { { value = "UP", text = "Up" }, { value = "DOWN", text = "Down" } } end,
            function() return S().xpDirection end,
            function(value) S().xpDirection = value end)
    end)
    L:Row(function(p)
        return Dropdown(p, "Display mode",
            function() return {
                { value = "FIXED", text = "Fixed position" },
                { value = "NAMEPLATE", text = "Above nameplate" },
            } end,
            function() return S().xpDisplayMode end,
            function(value)
                S().xpDisplayMode = value
                if XP_FLOATING_FRAMES.SetNameplatePositionSampling then XP_FLOATING_FRAMES.SetNameplatePositionSampling() end
            end)
    end, function(p)
        return Dropdown(p, "Layout",
            function() return { { value = "STACK", text = "No overlap" }, { value = "OVERLAP", text = "Overlap" } } end,
            function() return S().xpStackMode end, function(value) S().xpStackMode = value end)
    end)
    L:Add(Note(L.content,
        "Above nameplate uses the killed unit's visible nameplate. If the plate is unavailable when XP is awarded, the notification falls back to Fixed position."), 32)
    L:Add(Slider(L.content, "Visible time", 1, 10, 1, function() return S().xpDuration end,
        function(value) S().xpDuration = value end, function(value) return math.floor(value + 0.5) .. " s" end))
    L:Row(function(p) return OptionSlider(p, "Font size", "xpFontSize", 25, 10, 40, 1, nil, PixelFormat) end,
        function(p) return OptionSlider(p, "Opacity", "xpAlpha", 1, 0.1, 1, 0.05, nil, PercentFormat) end)
    L:Row(function(p) return OptionSlider(p, "Scale", "xpScale", 1, 0.5, 2, 0.05, nil, PercentFormat) end,
        function(p) return OptionCheck(p, "Text outline", "xpOutline", true) end)
    L:Row(function(p) return OptionSlider(p, "Stack spacing", "xpStackSpacing", 60, 20, 110, 5, nil, PixelFormat) end,
        function(p) return OptionSlider(p, "Travel distance", "xpTravelDistance", 72, 20, 180, 5, nil, PixelFormat) end)
    L:Add(Swatch(L.content, "Text color", function() local c = GetXPColor(S()); return c.r, c.g, c.b, 1 end,
        function(r, g, b) S().xpColorR, S().xpColorG, S().xpColorB = r, g, b end))
    L:Add(ResetButton(L.content, FLOATING_KEYS, function() L:Refresh() end), 24)
    L:Finish()
    return L
end

local function BuildToastPanel(parent)
    local L = NewPanel(parent)
    L:Add(Header(L.content, "Achievement toast"))
    L:Add(Check(L.content, "Show achievement toast",
        function() return S().showAchievementToast end,
        function(value) S().showAchievementToast = value end))
    L:Add(Slider(L.content, "Size", 0.75, 1.50, 0.05,
        function() return S().toastScale end,
        function(value)
            S().toastScale = value
            local preview = _G.ForeverPrestigePositionPreview
            if preview then preview:SetScale(value) end
        end,
        function(value) return math.floor(value * 100 + 0.5) .. "%" end))
    L:Row(function(p) return OptionSlider(p, "Visible time", "toastDuration", 4.1, 2, 12, 0.5, nil,
        function(value) return string.format("%.1f s", value) end) end,
        function(p) return OptionSlider(p, "Opacity", "toastAlpha", 1, 0.1, 1, 0.05, nil, PercentFormat) end)
    L:Row(function(p) return Dropdown(p, "Font", FontItems, function() return S().toastFont end,
        function(value) S().toastFont = value end) end,
        function(p) return OptionSlider(p, "Font size", "toastFontSize", 13, 9, 24, 1, nil, PixelFormat) end)
    L:Row(function(p) return KeySwatch(p, "Background color & opacity", "toastBg", { 0.025, 0.022, 0.018, 0.96 }, true) end,
        function(p) return KeySwatch(p, "Border color & opacity", "toastBorder", { 0.78, 0.58, 0.24, 1 }, true) end, 24)
    L:Row(function(p) return OptionSlider(p, "Border thickness", "toastBorderSize", 2, 0, 8, 1, nil, PixelFormat) end,
        function(p) return KeySwatch(p, "Heading color", "toastTitle", { 1, 0.83, 0.31, 1 }, true) end, 24)
    L:Add(KeySwatch(L.content, "Achievement name color", "toastText", { 0.94, 0.92, 0.86, 1 }, true))
    L:Row(function(p)
        return Button(p, "Move / lock position", 160, 24, ToggleToastMover)
    end, function(p)
        return Button(p, "Preview", 100, 24, function()
            local settings = S()
            local wasEnabled = settings.showAchievementToast
            settings.showAchievementToast = true
            ShowAchievementCelebration(ACHIEVEMENTS[1])
            settings.showAchievementToast = wasEnabled
        end)
    end, 24)
    L:Add(ResetButton(L.content, TOAST_KEYS, function() L:Refresh() end), 24)
    L:Finish()
    return L
end

local function BuildSoundPanel(parent)
    local L = NewPanel(parent)
    local soundDropdown
    L:Add(Header(L.content, "Achievement sound"))
    L:Add(Check(L.content, "Play a sound on unlock",
        function() return S().playAchievementSound end,
        function(value) S().playAchievementSound = value end))
    L:Add(Check(L.content, "Use bundled ForeverPrestige achievement sound",
        function() return S().useDefaultAchievementSound end,
        function(value)
            S().useDefaultAchievementSound = value
            if soundDropdown then soundDropdown:SetEnabled(not value) end
        end,
        "Play AchievmentSound1.ogg included with ForeverPrestige. Turn this off to select a custom SoundKit sound."))
    L:Row(function(p)
        soundDropdown = Dropdown(p, "Custom sound", SoundItems,
            function() return S().achievementSound or "ACHIEVEMENT" end,
            function(value) S().achievementSound = value; PlayAchievementSound(true) end)
        soundDropdown:SetEnabled(not S().useDefaultAchievementSound)
        return soundDropdown
    end, function(p)
        return Button(p, "Play preview", 110, 24, function() PlayAchievementSound(true) end)
    end)
    L:Add(Note(L.content,
        "Custom sounds include every named numeric SOUNDKIT entry exposed by this WoW client. Some internal game audio is not exposed to addons."))
    L:Finish()
    return L
end


local PROFILE_KEYS = {
    "uiScale", "uiAlpha", "uiFontDelta", "uiFont", "uiAccentR", "uiAccentG", "uiAccentB", "windowW", "windowH",
    "showMinimapButton", "minimapButtonAngle",
    "showPrestigeXPBar", "prestigeBarX", "prestigeBarY", "prestigeBarWidth", "prestigeBarHeight", "prestigeBarScale",
    "prestigeBarColor", "prestigeBarFillR", "prestigeBarFillG", "prestigeBarFillB", "prestigeBarFillA", "prestigeBarBgR", "prestigeBarBgG",
    "prestigeBarBgB", "prestigeBarBgA", "prestigeBarBorderR", "prestigeBarBorderG", "prestigeBarBorderB",
    "prestigeBarBorderA", "prestigeBarBorderSize", "prestigeBarHighlight", "prestigeBarAlpha", "prestigeBarFont",
    "prestigeBarFontSize", "prestigeBarOutline", "prestigeBarTextR", "prestigeBarTextG", "prestigeBarTextB",
    "prestigeBarPercentR", "prestigeBarPercentG", "prestigeBarPercentB", "prestigeBarShowValue", "prestigeBarShowPercent",
    "showPrestigeLevelHUD", "prestigeLevelAttachToPlayerFrame", "prestigeLevelX", "prestigeLevelY", "prestigeLevelScale",
    "prestigeLevelFrameSize", "prestigeLevelDiscSize", "prestigeLevelBgR", "prestigeLevelBgG", "prestigeLevelBgB",
    "prestigeLevelBgA", "prestigeLevelFrameAlpha", "prestigeLevelFrameTintR", "prestigeLevelFrameTintG",
    "prestigeLevelFrameTintB", "prestigeLevelFrameTintA", "prestigeLevelShowRank", "prestigeLevelFont",
    "prestigeLevelFontSize", "prestigeLevelNumberOffsetX", "prestigeLevelNumberOffsetY",
    "prestigeLevelOutline", "prestigeLevelTextR", "prestigeLevelTextG", "prestigeLevelTextB",
    "prestigeLevelTextTier", "prestigeLevelNumberAlpha", "prestigeLevelRankFont", "prestigeLevelRankFontSize",
    "prestigeLevelRankOutline", "prestigeLevelRankTextR", "prestigeLevelRankTextG", "prestigeLevelRankTextB",
    "prestigeLevelRankTextA", "showFloatingXP", "showPrestigeLevelTooltip", "xpFont", "xpFontSize", "xpColor", "xpColorR", "xpColorG",
    "xpColorB", "xpDirection", "xpStackMode", "xpDisplayMode", "xpDuration", "xpAlpha", "xpScale", "xpOutline", "xpStackSpacing",
    "xpTravelDistance", "showAchievementToast", "toastPosition", "toastX", "toastY", "toastScale", "toastDuration",
    "toastAlpha", "toastFont", "toastFontSize", "toastBgR", "toastBgG", "toastBgB", "toastBgA", "toastBorderR",
    "toastBorderG", "toastBorderB", "toastBorderA", "toastBorderSize", "toastTitleR", "toastTitleG", "toastTitleB",
    "toastTitleA", "toastTextR", "toastTextG", "toastTextB", "toastTextA", "playAchievementSound",
    "useDefaultAchievementSound", "achievementSound",
}
local PROFILE_LOOKUP = {}
for _, key in ipairs(PROFILE_KEYS) do PROFILE_LOOKUP[key] = true end
local function ProfileStore()
    ForeverPrestigeAccountDB.uiProfiles = ForeverPrestigeAccountDB.uiProfiles or {}
    return ForeverPrestigeAccountDB.uiProfiles
end
local function ExportUISettings(settings)
    local output = { "FPUI1" }
    for _, key in ipairs(PROFILE_KEYS) do
        local value = settings[key]
        if value ~= nil and type(value) ~= "table" then
            local encoded = type(value) == "boolean" and (value and "true" or "false") or tostring(value)
            if not encoded:find("[;=]") then output[#output + 1] = key .. "=" .. encoded end
        end
    end
    return table.concat(output, ";")
end
local function ImportUISettings(payload)
    if type(payload) ~= "string" or not payload:match("^FPUI1;") then return false end
    local count = 0
    for pair in payload:gmatch("[^;]+") do
        local key, value = pair:match("^([^=]+)=(.*)$")
        if key and PROFILE_LOOKUP[key] then
            if value == "true" or value == "false" then S()[key] = value == "true"; count = count + 1
            elseif tonumber(value) ~= nil then S()[key] = tonumber(value); count = count + 1
            elseif key == "xpDirection" and (value == "UP" or value == "DOWN") then S()[key] = value; count = count + 1
            elseif key == "xpStackMode" and (value == "STACK" or value == "OVERLAP") then S()[key] = value; count = count + 1
            elseif key == "xpDisplayMode" and (value == "FIXED" or value == "NAMEPLATE") then S()[key] = value; count = count + 1
            elseif key == "achievementSound" and value:match("^[%w_]+$") then S()[key] = value; count = count + 1
            elseif key == "toastPosition" and (value == "TOP" or value == "CENTER" or value == "BOTTOM") then S()[key] = value; count = count + 1
            end
        end
    end
    return count > 0, count
end
local function ApplyImportedSettings()
    InitializeProfile(ForeverPrestigeDB)
    local settings = S()
    windowAlpha = tonumber(settings.uiAlpha) or 0.97
    UI.ApplyUIFont(settings.uiFont)
    ApplyFontDelta(tonumber(settings.uiFontDelta) or 0)
    ApplyAccent(tonumber(settings.uiAccentR) or 0.96, tonumber(settings.uiAccentG) or 0.73, tonumber(settings.uiAccentB) or 0.26)
    if uiFrame then
        uiFrame:SetScale(tonumber(settings.uiScale) or 1)
        if uiFrame.bg then uiFrame.bg:SetAlpha(windowAlpha) end
        if settings.windowW and settings.windowH then
            uiFrame:SetSize(settings.windowW, settings.windowH)
        else
            uiFrame:SetSize(700, 560)
            uiFrame:ClearAllPoints()
            uiFrame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        end
    end
    CreatePrestigeHUD()
    if UI.UpdateMinimapButton then UI.UpdateMinimapButton() end
    if XP_FLOATING_FRAMES.SetNameplatePositionSampling then XP_FLOATING_FRAMES.SetNameplatePositionSampling() end
    if refreshers.settings then refreshers.settings() end
end
local function BuildProfilesPanel(parent)
    local L = NewPanel(parent)
    local selected = ""
    local name = CreateFrame("EditBox", nil, L.content)
    name:SetSize(240, 22); name:SetAutoFocus(false); name:SetFont(T.fontPath, 12, "")
    name:SetTextColor(T.text[1], T.text[2], T.text[3], 1); name:SetMaxLetters(32)
    name.bg = Tex(name, "BACKGROUND", T.panelHi); name.bg:SetAllPoints(name); AddBorder(name, T.border, 1)
    name:SetText("My profile")
    L:Add(Header(L.content, "Saved profiles"))
    L:Add(Note(L.content, "Profiles are saved account-wide and contain addon appearance and notification settings only. Prestige progress and achievements are never included."), 38)
    L:Add(name, 26)
    L:Add(Button(L.content, "Save current settings as profile", 220, 26, function()
        local profileName = (name:GetText() or ""):match("^%s*(.-)%s*$")
        if profileName == "" then Print("Enter a profile name first."); return end
        local saved = {}
        for _, key in ipairs(PROFILE_KEYS) do local value = S()[key]; if value ~= nil and type(value) ~= "table" then saved[key] = value end end
        ProfileStore()[profileName] = saved; selected = profileName
        Print("UI profile saved: " .. profileName)
        if UI.profilePanel then UI.profilePanel:Refresh() end
    end), 30)
    local selector = Dropdown(L.content, "Profile", function()
        local names, items = {}, {}
        for profileName in pairs(ProfileStore()) do names[#names + 1] = profileName end
        table.sort(names)
        for _, profileName in ipairs(names) do items[#items + 1] = { value = profileName, text = profileName } end
        if #items == 0 then items[1] = { value = "", text = "No saved profiles" } end
        return items
    end, function()
        if selected ~= "" and ProfileStore()[selected] then return selected end
        for profileName in pairs(ProfileStore()) do selected = profileName; return profileName end
        return ""
    end, function(value) selected = value end)
    L:Add(selector, 48)
    L:Row(function(p) return Button(p, "Apply profile", 120, 26, function()
        local saved = ProfileStore()[selected]
        if not saved then Print("Select a saved profile first."); return end
        for _, key in ipairs(PROFILE_KEYS) do S()[key] = nil end
        for key, value in pairs(saved) do if PROFILE_LOOKUP[key] then S()[key] = value end end
        ApplyImportedSettings(); Print("UI profile applied: " .. selected)
    end) end, function(p) return Button(p, "Delete profile", 120, 26, function()
        if selected == "" or not ProfileStore()[selected] then return end
        ProfileStore()[selected] = nil; Print("UI profile deleted: " .. selected)
        selected = ""; if UI.profilePanel then UI.profilePanel:Refresh() end
    end) end, 28)
    L:Add(Header(L.content, "Import / export"))
    local transfer = CreateFrame("EditBox", nil, L.content)
    transfer:SetSize(450, 62); transfer:SetAutoFocus(false)
    if transfer.SetMultiLine then transfer:SetMultiLine(true) end
    if transfer.SetMaxLetters then transfer:SetMaxLetters(4096) end
    transfer:SetFont(T.fontPath, 10, ""); transfer:SetTextColor(T.text[1], T.text[2], T.text[3], 1)
    transfer:SetJustifyH("LEFT"); transfer:SetJustifyV("TOP")
    transfer.bg = Tex(transfer, "BACKGROUND", T.panelHi); transfer.bg:SetAllPoints(transfer); AddBorder(transfer, T.border, 1)
    L:Add(transfer, 66)
    L:Row(function(p) return Button(p, "Export current settings", 170, 26, function()
        transfer:SetText(ExportUISettings(S())); transfer:SetFocus()
        if transfer.HighlightText then transfer:HighlightText() end
    end) end, function(p) return Button(p, "Import settings", 120, 26, function()
        local ok, count = ImportUISettings(transfer:GetText() or "")
        if not ok then Print("Invalid or empty ForeverPrestige settings string."); return end
        ApplyImportedSettings(); Print("Imported " .. tostring(count) .. " settings.")
    end) end, 28)
    L:Add(Note(L.content, "Export: click Export, then Ctrl+C. Import: paste a FPUI1 string into the field and click Import. Only known settings are accepted; no code is executed."), 42)
    L:Add(Button(L.content, "Reset all addon UI settings", 210, 26, function()
        for _, key in ipairs(PROFILE_KEYS) do S()[key] = nil end
        S().windowPoint = nil
        ApplyImportedSettings()
        Print("All addon UI settings restored to defaults.")
    end), 30)
    L:Finish(); UI.profilePanel = L
    return L
end

local SETTINGS_TREE = {
    { group = "GENERAL" },
    { key = "general", label = "Window & notifications", build = BuildGeneralPanel },
    { group = "PRESTIGE HUD" },
    { key = "bar", label = "XP bar", build = BuildBarPanel },
    { key = "level", label = "Level badge", build = BuildLevelPanel },
    { group = "REWARDS" },
    { key = "floating", label = "Floating XP", build = BuildFloatingPanel },
    { key = "toast", label = "Achievement toast", build = BuildToastPanel },
    { key = "sound", label = "Sound", build = BuildSoundPanel },
    { group = "PROFILES" },
    { key = "profiles", label = "Profiles & import/export", build = BuildProfilesPanel },
}

local function BuildSettingsPage(page)
    local tree = CreateFrame("Frame", nil, page)
    tree:SetWidth(176)
    tree:SetPoint("TOPLEFT", page, "TOPLEFT", 0, 0)
    tree:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, 0)
    tree.bg = Tex(tree, "BACKGROUND", T.panel)
    tree.bg:SetAllPoints(tree)

    local canvas = CreateFrame("Frame", nil, page)
    canvas:SetPoint("TOPLEFT", tree, "TOPRIGHT", 14, 0)
    canvas:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0)

    local items = {}
    local panels = {}
    local active

    local function Show(key)
        active = key
        CloseMenu()
        for _, item in ipairs(items) do
            local selected = item.key == key
            SetShown(item.selectedBar, selected)
            if selected then
                item.bg:SetAlpha(1)
                item.label:SetTextColor(T.accent[1], T.accent[2], T.accent[3], 1)
            else
                item.bg:SetAlpha(0)
                item.label:SetTextColor(T.text[1], T.text[2], T.text[3], 1)
            end
        end
        for panelKey, panel in pairs(panels) do
            SetShown(panel.area.scroll, panelKey == key)
        end
        if not panels[key] then
            for _, entry in ipairs(SETTINGS_TREE) do
                if entry.key == key then
                    local host = CreateFrame("Frame", nil, canvas)
                    host:SetAllPoints(canvas)
                    local panel = entry.build(host)
                    panels[key] = panel
                end
            end
        end
        if panels[key] then
            panels[key]:Refresh()
            panels[key].area.Reset()
        end
    end

    local y = -8
    for _, entry in ipairs(SETTINGS_TREE) do
        if entry.group then
            local heading = Text(tree, 10, T.muted, "LEFT")
            heading:SetPoint("TOPLEFT", tree, "TOPLEFT", 12, y - 6)
            heading:SetText(entry.group)
            y = y - 26
        else
            local item = CreateFrame("Button", nil, tree)
            item:SetHeight(26)
            item:SetPoint("TOPLEFT", tree, "TOPLEFT", 0, y)
            item:SetPoint("TOPRIGHT", tree, "TOPRIGHT", 0, y)
            item.key = entry.key
            item.bg = Tex(item, "BACKGROUND", T.panelHi)
            item.bg:SetAllPoints(item)
            item.bg:SetAlpha(0)
            item.selectedBar = Tex(item, "ARTWORK", T.accent)
            item.selectedBar:SetPoint("TOPLEFT", item, "TOPLEFT", 0, 0)
            item.selectedBar:SetPoint("BOTTOMLEFT", item, "BOTTOMLEFT", 0, 0)
            item.selectedBar:SetWidth(3)
            OnAccent(function(r, g, b) item.selectedBar:SetVertexColor(r, g, b, 1) end)
            item.label = Text(item, 12, T.text, "LEFT")
            item.label:SetPoint("LEFT", item, "LEFT", 14, 0)
            item.label:SetText(entry.label)
            item:SetScript("OnEnter", function(self)
                if self.key ~= active then self.bg:SetAlpha(0.6) end
            end)
            item:SetScript("OnLeave", function(self)
                if self.key ~= active then self.bg:SetAlpha(0) end
            end)
            item:SetScript("OnClick", function() Show(entry.key) end)
            items[#items + 1] = item
            y = y - 26
        end
    end

    page.ShowCategory = Show
    page.RefreshAll = function()
        for _, panel in pairs(panels) do panel:Refresh() end
    end
    refreshers.settings = page.RefreshAll
    page:SetScript("OnHide", CloseMenu)
    Show("general")
end

-- ---------------------------------------------------------
-- Cards and grids
-- ---------------------------------------------------------

local function Card(parent, height)
    local card = CreateFrame("Frame", nil, parent)
    card:SetHeight(height or 70)
    card.bg = Tex(card, "BACKGROUND", T.panel)
    card.bg:SetAllPoints(card)
    AddBorder(card, T.border, 1)
    return card
end

local function StatCard(parent, title)
    local card = Card(parent, 66)
    card.accentLine = Tex(card, "ARTWORK", T.accent)
    card.accentLine:SetPoint("TOPLEFT", card, "TOPLEFT", 0, 0)
    card.accentLine:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 0, 0)
    card.accentLine:SetWidth(3)
    OnAccent(function(r, g, b) card.accentLine:SetVertexColor(r, g, b, 1) end)
    card.title = Text(card, 10, T.muted, "LEFT")
    card.title:SetPoint("TOPLEFT", card, "TOPLEFT", 14, -12)
    card.title:SetText(string.upper(title))
    card.value = Text(card, 20, T.text, "LEFT")
    card.value:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 14, 11)
    card.value:SetText("0")
    return card
end

-- Place `cards` in `columns` columns inside `container`, resizing on every size change.
local function Grid(container, cards, columns, topOffset, gap, rowHeight)
    gap = gap or 8
    local function Layout()
        local width = container:GetWidth() or 0
        if width < 20 then return end
        local cardWidth = (width - gap * (columns - 1)) / columns
        for index, card in ipairs(cards) do
            local column = (index - 1) % columns
            local row = math.floor((index - 1) / columns)
            card:ClearAllPoints()
            card:SetPoint("TOPLEFT", container, "TOPLEFT", column * (cardWidth + gap), topOffset - row * (rowHeight + gap))
            card:SetWidth(cardWidth)
        end
    end
    if container.HookScript then container:HookScript("OnSizeChanged", Layout) end
    relayouts[#relayouts + 1] = Layout
    Layout()
    return Layout
end

-- ---------------------------------------------------------
-- Main window
-- ---------------------------------------------------------

local function RegisterForEscape(frameName)
    if type(UISpecialFrames) ~= "table" then UISpecialFrames = {} end
    for _, registered in ipairs(UISpecialFrames) do
        if registered == frameName then return end
    end
    table.insert(UISpecialFrames, frameName)
end

local pagesByKey = {}
local tabButtons = {}
local activeTab = "overview"

local CATEGORY_ICONS = {
    Questing = "Interface\\Icons\\INV_Misc_Note_01",
    Prestige = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
    Combat = "Interface\\Icons\\Ability_MeleeDamage",
    Exploration = "Interface\\Icons\\INV_Misc_Map_01",
    Legacy = "Interface\\Icons\\INV_Misc_Book_09",
    Collection = "Interface\\Icons\\INV_Misc_Book_09",
    ["Dungeons & Raids"] = "Interface\\Icons\\INV_Misc_Key_03",
}

local function ShowTab(name)
    if not pagesByKey[name] then return end
    activeTab = name
    CloseMenu()
    for key, page in pairs(pagesByKey) do
        if key == name then page:Show() else page:Hide() end
    end
    for key, tab in pairs(tabButtons) do
        tab.selected = key == name
        SetShown(tab.underline, key == name)
        if key == name then
            tab.label:SetTextColor(T.accent[1], T.accent[2], T.accent[3], 1)
        else
            tab.label:SetTextColor(T.muted[1], T.muted[2], T.muted[3], 1)
        end
    end
    for _, relayout in ipairs(relayouts) do relayout() end
    if refreshers[name] then refreshers[name]() end
end

local function BuildOverviewPage(page)
    local hero = Card(page, 150)
    hero:SetPoint("TOPLEFT", page, "TOPLEFT", 0, 0)
    hero:SetPoint("TOPRIGHT", page, "TOPRIGHT", 0, 0)

    local badge = CreateFrame("Frame", nil, hero)
    badge:SetSize(130, 130)
    badge:SetPoint("LEFT", hero, "LEFT", 14, 0)
    badge.disc = badge:CreateTexture(nil, "BACKGROUND")
    badge.disc:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    badge.disc:SetVertexColor(0.015, 0.015, 0.018, 1)
    badge.disc:SetSize(PRESTIGE_DISC_SIZE * 1.15, PRESTIGE_DISC_SIZE * 1.15)
    badge.disc:SetPoint("CENTER", badge, "CENTER", 0, 0)
    badge.ring = badge:CreateTexture(nil, "ARTWORK")
    badge.ring:SetTexture(PRESTIGE_FRAME_PATH .. "1")
    badge.ring:SetSize(PRESTIGE_FRAME_SIZE * 1.15, PRESTIGE_FRAME_SIZE * 1.15)
    badge.ring:SetPoint("CENTER", badge, "CENTER", 0, 0)
    badge.number = Text(badge, 26, T.text, "CENTER")
    badge.number:SetPoint("CENTER", badge, "CENTER", 0, 0)

    hero.caption = Text(hero, 10, T.muted, "LEFT")
    hero.caption:SetPoint("TOPLEFT", hero, "TOPLEFT", 160, -20)
    hero.caption:SetText("PRESTIGE RANK")
    hero.rank = Text(hero, 22, T.accent, "LEFT")
    hero.rank:SetPoint("TOPLEFT", hero.caption, "BOTTOMLEFT", 0, -4)
    hero.next = Text(hero, 11, T.muted, "LEFT")
    hero.next:SetPoint("TOPLEFT", hero.rank, "BOTTOMLEFT", 0, -4)
    hero.xp = Text(hero, 12, T.text, "LEFT")
    hero.xp:SetPoint("BOTTOMLEFT", hero, "BOTTOMLEFT", 160, 40)
    hero.percent = Text(hero, 12, T.accent, "RIGHT")
    hero.percent:SetPoint("BOTTOMRIGHT", hero, "BOTTOMRIGHT", -16, 40)

    local bar = CreateFrame("StatusBar", nil, hero)
    bar:SetHeight(14)
    bar:SetPoint("BOTTOMLEFT", hero, "BOTTOMLEFT", 160, 18)
    bar:SetPoint("BOTTOMRIGHT", hero, "BOTTOMRIGHT", -16, 18)
    bar:SetStatusBarTexture(WHITE)
    bar:SetMinMaxValues(0, 1)
    bar:SetValue(0)
    bar.bg = Tex(bar, "BACKGROUND", T.panelHi)
    bar.bg:SetAllPoints(bar)
    AddBorder(bar, T.border, 1)
    OnAccent(function(r, g, b) bar:SetStatusBarColor(r, g, b, 1) end)

    local title = Text(page, 13, T.accent, "LEFT")
    title:SetPoint("TOPLEFT", page, "TOPLEFT", 2, -170)
    title:SetText("CHARACTER PROGRESS")
    OnAccent(function(r, g, b) title:SetTextColor(r, g, b, 1) end)

    local quests = StatCard(page, "Quests completed")
    local kills = StatCard(page, "Enemies defeated")
    local achievements = StatCard(page, "Achievements")
    Grid(page, { quests, kills, achievements }, 3, -196, 8, 66)

    -- Compact, persistent recent-unlocks panel; intentionally independent of
    -- the existing Overview hero and statistic cards.
    local recent = Card(page, 174)
    recent:SetHeight(170)
    recent:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -270)
    recent:SetPoint("TOPRIGHT", page, "TOPRIGHT", 0, -270)
    local recentTitle = Text(recent, 11, T.accent, "LEFT")
    recentTitle:SetPoint("TOPLEFT", recent, "TOPLEFT", 12, -10)
    recentTitle:SetText("RECENT ACHIEVEMENTS")
    OnAccent(function(r, g, b) recentTitle:SetTextColor(r, g, b, 1) end)

    local recentRows = {}
    for index = 1, 5 do
        local row = CreateFrame("Frame", nil, recent)
        row:SetHeight(26)
        row:SetPoint("TOPLEFT", recent, "TOPLEFT", 10, -30 - (index - 1) * 27)
        row:SetPoint("TOPRIGHT", recent, "TOPRIGHT", -10, -30 - (index - 1) * 27)
        row.icon = row:CreateTexture(nil, "ARTWORK")
        row.icon:SetSize(22, 22)
        row.icon:SetPoint("LEFT", row, "LEFT", 0, 0)
        row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        row.name = Text(row, 11, T.text, "LEFT")
        row.name:SetPoint("TOPLEFT", row, "TOPLEFT", 32, -1)
        row.name:SetPoint("RIGHT", row, "RIGHT", -4, 0)
        row.name:SetWordWrap(false)
        row.meta = Text(row, 9, T.muted, "LEFT")
        row.meta:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 32, 1)
        row.meta:SetPoint("RIGHT", row, "RIGHT", -4, 0)
        row.meta:SetWordWrap(false)
        row:Hide()
        recentRows[index] = row
    end
    local recentEmpty = Text(recent, 11, T.muted, "CENTER")
    recentEmpty:SetPoint("CENTER", recent, "CENTER", 0, -8)
    recentEmpty:SetText("No achievements unlocked yet.")

    local footer = Text(page, 11, T.muted, "CENTER")
    footer:SetPoint("BOTTOM", page, "BOTTOM", 0, 4)
    footer:SetText("Every quest, kill and milestone moves your legacy forward.")

    refreshers.overview = function()
        local profile = ForeverPrestigeDB
        local level = tonumber(profile.prestigeLevel) or 0
        local current = tonumber(profile.currentXP) or 0
        local required = math.max(1, GetRequiredXP(level + 1))
        local progress = math.min(current / required, 1)
        local tier = GetPrestigeHUDTier(level)
        badge.ring:SetTexture(PRESTIGE_FRAME_PATH .. tostring(tier.frame or 1))
        if badge.ring.SetDesaturated then badge.ring:SetDesaturated(tier.locked and true or false) end
        badge.number:SetText(FormatNumber(level))
        hero.rank:SetText(tier.name)
        hero.rank:SetTextColor(tier.r, tier.g, tier.b, 1)
        local nextTier
        for _, candidate in ipairs(PRESTIGE_HUD_TIERS) do
            if candidate.level > level then nextTier = candidate break end
        end
        if nextTier then
            hero.next:SetText("Next rank: " .. nextTier.name .. " at level " .. FormatNumber(nextTier.level))
        else
            hero.next:SetText("Highest rank reached")
        end
        hero.xp:SetText(FormatNumber(current) .. " / " .. FormatNumber(required) .. " XP")
        hero.percent:SetText(math.floor(progress * 100) .. "%")
        bar:SetMinMaxValues(0, required)
        bar:SetValue(math.min(current, required))

        local unlocked = 0
        for _, achievement in ipairs(ACHIEVEMENTS) do
            if profile.achievements[achievement.id] then unlocked = unlocked + 1 end
        end
        quests.value:SetText(FormatNumber(profile.completedQuests))
        kills.value:SetText(FormatNumber(profile.stats.kills or 0))
        achievements.value:SetText(unlocked .. " / " .. #ACHIEVEMENTS)

        EnsureAchievementIcons()
        BackfillRecentAchievementHistory(profile)
        local recentList = profile.recentAchievements or {}
        recentEmpty:SetShown(#recentList == 0)
        for index, row in ipairs(recentRows) do
            local entry = recentList[index]
            if entry then
                local icon = entry.icon
                if type(icon) ~= "string" or icon == "" then
                    icon = ACHIEVEMENT_ICON_FALLBACKS[entry.category]
                        or ACHIEVEMENT_ICON_FALLBACKS.Questing
                end
                row.icon:SetTexture(icon)
                row.name:SetText(entry.name or entry.id or "Achievement")
                row.meta:SetText((entry.category or "Achievement") .. "  |  "
                    .. tostring(entry.time or "Recently unlocked"))
                row:Show()
            else
                row:Hide()
            end
        end
    end
end

local function BuildAchievementsPage(page)
    local selMain, selSub, selThird = "ALL", nil, nil
    local pageNumber = 1
    local ROW_STEP = 84
    local ROW_HEIGHT = 76
    local LIST_TOP = 54
    local PROGRESS_BLUE = { 0.10, 0.46, 0.96 }
    local MAX_ROWS = 30
    local TREE_WIDTH = 200

    local MAIN_ORDER = { "Questing", "Combat", "Exploration", "Dungeons & Raids", "Prestige", "Legacy", "Collection" }
    local SUB_ORDER = {
        Questing = { "Quest Types", "Repeatable Quests", "Eastern Kingdoms", "Kalimdor" },
        Combat = { "Creatures", "Elites", "Rares", "Bosses" },
        Collection = { "Transmog", "Tradecrafts", "Mounts", "Pets", "Reputation", "Overall" },
    }
    local QUEST_TYPE_STATS = {
        questProfession = true, questDungeon = true, questRaid = true, questGroup = true,
        questPvP = true, questHeroic = true, questLegendary = true,
    }
    local COMBAT_SUB = {
        normalKills = "Creatures", eliteKills = "Elites", rareEliteKills = "Elites",
        rareKills = "Rares", worldBossKills = "Bosses",
    }
    local TRANSMOG_SUBCATEGORIES = {
        HEAD = "Armor", SHOULDERS = "Armor", CHEST = "Armor", WRISTS = "Armor",
        HANDS = "Armor", WAIST = "Armor", LEGS = "Armor", FEET = "Armor", BACK = "Armor",
        WAND = "Weapons",
        ONEH_AXE = "Weapons",
        ONEH_SWORD = "Weapons",
        ONEH_MACE = "Weapons",
        DAGGER = "Weapons",
        FIST = "Weapons",
        SHIELD = "Weapons",
        HOLDABLE = "Weapons",
        TWOH_AXE = "Weapons",
        TWOH_SWORD = "Weapons",
        TWOH_MACE = "Weapons",
        STAFF = "Weapons",
        POLEARM = "Weapons",
        BOW = "Weapons",
        GUN = "Weapons",
        CROSSBOW = "Weapons",
        WARGLAIVES = "Weapons",
        PAIRED = "Weapons",
    }
    local dungeonGroups = {}

    local function DungeonGroup(achievementID)
        local key = tostring(achievementID)
        if dungeonGroups[key] == nil then
            local name = false
            if type(GetAchievementInfo) == "function" then
                local ok, _, groupName = pcall(GetAchievementInfo, tonumber(achievementID))
                if ok and type(groupName) == "string" and groupName ~= "" then name = groupName end
            end
            dungeonGroups[key] = name
        end
        return dungeonGroups[key] or "Dungeon Challenges"
    end

    -- Which subcategory (inside the main category) an achievement belongs to.
    -- nil means it is a general achievement of the main category.
    local function SubcategoryOf(a)
        local category = a.category
        if category == "Questing" then
            if a.continent then return a.continent end
            if type(a.id) == "string" and a.id:find("^QUEST_LOCATION_") then return "Other Zones" end
            if QUEST_TYPE_STATS[a.stat] then return "Quest Types" end
            if a.stat == "repeatableQuests" or a.stat == "repeatableQuestCompletions" then return "Repeatable Quests" end
        elseif category == "Combat" then
            return COMBAT_SUB[a.stat]
        elseif category == "Legacy" then
            local meta = ForeverPrestigeAccountDB and ForeverPrestigeAccountDB.legacyAchievementMeta
            meta = meta and a.nativeAchievementID and meta[tostring(a.nativeAchievementID)]
            return meta and meta.nativeCategory or nil
        elseif category == "Dungeons & Raids" then
            if a.criterionID then
                local criteria = ForeverPrestigeAccountDB and ForeverPrestigeAccountDB.legacyDungeonCriteria
                local entry = criteria and criteria[tostring(a.criterionID)]
                return entry and entry.achievementID and DungeonGroup(entry.achievementID) or "Dungeon Challenges"
            end
        elseif category == "Collection" then
            if a.transmogSlot or a.transmogOverall then return "Transmog" end
            if a.collectionGroup then return a.collectionGroup end
            if a.collectionOverall then return "Overall" end
        end
        return nil
    end

    local function ThirdCategoryOf(a, subKey)
        if subKey == "Transmog" then
            if a.transmogSlot then return TRANSMOG_SUBCATEGORIES[a.transmogSlot] end
            if a.transmogOverall then return "Overall" end
        elseif subKey == "Tradecrafts" then
            return a.collectionSubgroup
        end
        return nil
    end

    local function OrderOf(list, key)
        for index, value in ipairs(list or {}) do if value == key then return index end end
        return 1000
    end

    local function BuildIndex()
        local profile = ForeverPrestigeDB
        local mains, byKey = {}, {}
        for _, a in ipairs(ACHIEVEMENTS) do
            local key = a.category or "Other"
            local main = byKey[key]
            if not main then
                main = { key = key, direct = {}, subs = {}, subList = {}, all = {}, done = 0, directDone = 0 }
                byKey[key] = main
                mains[#mains + 1] = main
            end
            local isDone = profile.achievements[a.id] and true or false
            main.all[#main.all + 1] = a
            if isDone then main.done = main.done + 1 end
            local subKey = SubcategoryOf(a)
            if subKey then
                local sub = main.subs[subKey]
                if not sub then
                    sub = { key = subKey, list = {}, done = 0, children = {}, childList = {} }
                    main.subs[subKey] = sub
                    main.subList[#main.subList + 1] = sub
                end
                sub.list[#sub.list + 1] = a
                if isDone then sub.done = sub.done + 1 end
                local childKey = ThirdCategoryOf(a, subKey)
                if childKey then
                    local child = sub.children[childKey]
                    if not child then
                        child = { key = childKey, list = {}, done = 0 }
                        sub.children[childKey] = child
                        sub.childList[#sub.childList + 1] = child
                    end
                    child.list[#child.list + 1] = a
                    if isDone then child.done = child.done + 1 end
                end
            else
                main.direct[#main.direct + 1] = a
                if isDone then main.directDone = main.directDone + 1 end
            end
        end
        table.sort(mains, function(x, y)
            local ox, oy = OrderOf(MAIN_ORDER, x.key), OrderOf(MAIN_ORDER, y.key)
            if ox ~= oy then return ox < oy end
            return x.key < y.key
        end)
        for _, main in ipairs(mains) do
            local order = SUB_ORDER[main.key]
            table.sort(main.subList, function(x, y)
                local ox, oy = OrderOf(order, x.key), OrderOf(order, y.key)
                if ox ~= oy then return ox < oy end
                return string.lower(x.key) < string.lower(y.key)
            end)
            for _, sub in ipairs(main.subList) do
                table.sort(sub.childList, function(x, y)
                    if sub.key == "Transmog" then
                        local order = { Armor = 1, Weapons = 2, Overall = 3 }
                        local ox, oy = order[x.key] or 1000, order[y.key] or 1000
                        if ox ~= oy then return ox < oy end
                    end
                    return string.lower(x.key) < string.lower(y.key)
                end)
                local zoneList = false
                for _, a in ipairs(sub.list) do if a.zone then zoneList = true break end end
                if zoneList then
                    table.sort(sub.list, function(x, y)
                        local cx = type(x.id) == "string" and x.id:find("^QUEST_CONTINENT_") and 0 or 1
                        local cy = type(y.id) == "string" and y.id:find("^QUEST_CONTINENT_") and 0 or 1
                        if cx ~= cy then return cx < cy end
                        return string.lower(x.name or "") < string.lower(y.name or "")
                    end)
                end
            end
        end
        return mains, byKey
    end

    -- Left: category tree (main categories expand into subcategories).
    local tree = CreateFrame("Frame", nil, page)
    tree:SetWidth(TREE_WIDTH)
    tree:SetPoint("TOPLEFT", page, "TOPLEFT", 0, 0)
    tree:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, 0)
    tree.bg = Tex(tree, "BACKGROUND", T.panel)
    tree.bg:SetAllPoints(tree)
    AddBorder(tree, T.border, 1)
    local treeArea = ScrollArea(tree)
    treeArea.scroll:SetPoint("TOPLEFT", tree, "TOPLEFT", 1, -4)
    treeArea.scroll:SetPoint("BOTTOMRIGHT", tree, "BOTTOMRIGHT", -1, 4)
    local treeRows = {}

    -- Right: achievement list.
    local list = CreateFrame("Frame", nil, page)
    list:SetPoint("TOPLEFT", tree, "TOPRIGHT", 12, 0)
    list:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0)

    local title = Text(list, 14, T.accent, "LEFT")
    title:SetPoint("TOPLEFT", list, "TOPLEFT", 2, -2)
    OnAccent(function(r, g, b) title:SetTextColor(r, g, b, 1) end)
    local summaryBar = CreateFrame("StatusBar", nil, list)
    summaryBar:SetHeight(16)
    summaryBar:SetPoint("TOPLEFT", list, "TOPLEFT", 0, -24)
    summaryBar:SetPoint("TOPRIGHT", list, "TOPRIGHT", 0, -24)
    summaryBar:SetStatusBarTexture(WHITE)
    summaryBar:SetStatusBarColor(PROGRESS_BLUE[1], PROGRESS_BLUE[2], PROGRESS_BLUE[3], 1)
    summaryBar:SetMinMaxValues(0, 1)
    summaryBar:SetValue(0)
    summaryBar.bg = Tex(summaryBar, "BACKGROUND", { 0.035, 0.04, 0.05, 1 })
    summaryBar.bg:SetAllPoints(summaryBar)
    AddBorder(summaryBar, { 0, 0, 0, 1 }, 1)
    local count = Text(summaryBar, 11, T.text, "CENTER")
    count:SetPoint("CENTER", summaryBar, "CENTER", 0, 0)

    local rows = {}
    for index = 1, MAX_ROWS do
        local row = Card(list, ROW_HEIGHT)
        row:SetPoint("TOPLEFT", list, "TOPLEFT", 0, -LIST_TOP - (index - 1) * ROW_STEP)
        row:SetPoint("TOPRIGHT", list, "TOPRIGHT", 0, -LIST_TOP - (index - 1) * ROW_STEP)
        row:EnableMouse(true)

        row.stripe = Tex(row, "ARTWORK", T.accent)
        row.stripe:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
        row.stripe:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 0)
        row.stripe:SetWidth(3)

        -- Large framed icon, like the retail achievement frame.
        row.iconFrame = CreateFrame("Frame", nil, row)
        row.iconFrame:SetSize(58, 58)
        row.iconFrame:SetPoint("LEFT", row, "LEFT", 14, 0)
        row.iconFrame.bg = Tex(row.iconFrame, "BACKGROUND", { 0.02, 0.02, 0.025, 1 })
        row.iconFrame.bg:SetAllPoints(row.iconFrame)
        AddBorder(row.iconFrame, T.line, 2)
        row.icon = row.iconFrame:CreateTexture(nil, "ARTWORK")
        row.icon:SetPoint("TOPLEFT", row.iconFrame, "TOPLEFT", 3, -3)
        row.icon:SetPoint("BOTTOMRIGHT", row.iconFrame, "BOTTOMRIGHT", -3, 3)
        row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        row.name = Text(row, 14, T.text, "LEFT")
        row.name:SetPoint("TOPLEFT", row.iconFrame, "TOPRIGHT", 14, -1)
        row.name:SetPoint("RIGHT", row, "RIGHT", -120, 0)
        row.name:SetWordWrap(false)

        row.status = Text(row, 11, T.green, "RIGHT")
        row.status:SetPoint("TOPRIGHT", row, "TOPRIGHT", -14, -10)

        row.description = Text(row, 11, T.muted, "LEFT")
        row.description:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -5)
        row.description:SetPoint("RIGHT", row, "RIGHT", -14, 0)
        row.description:SetHeight(28)
        row.description:SetJustifyV("TOP")
        row.description:SetWordWrap(true)
        if row.description.SetMaxLines then row.description:SetMaxLines(2) end

        -- Progress bar along the bottom with the count on the right.
        row.bar = CreateFrame("StatusBar", nil, row)
        row.bar:SetHeight(14)
        row.bar:SetPoint("BOTTOMLEFT", row.iconFrame, "BOTTOMRIGHT", 14, 0)
        row.bar:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -130, 11)
        row.bar:SetStatusBarTexture(WHITE)
        row.bar:SetMinMaxValues(0, 1)
        row.bar:SetValue(0)
        row.bar.bg = Tex(row.bar, "BACKGROUND", { 0.035, 0.04, 0.05, 1 })
        row.bar.bg:SetAllPoints(row.bar)
        AddBorder(row.bar, { 0.0, 0.0, 0.0, 1 }, 1)
        row.bar.shine = Tex(row.bar, "OVERLAY", { 1, 1, 1, 0.12 })
        row.bar.shine:SetPoint("TOPLEFT", row.bar, "TOPLEFT", 1, -1)
        row.bar.shine:SetPoint("TOPRIGHT", row.bar, "TOPRIGHT", -1, -1)
        row.bar.shine:SetHeight(5)

        row.count = Text(row, 13, T.accent, "RIGHT")
        row.count:SetPoint("RIGHT", row, "RIGHT", -14, 0)
        row.count:SetPoint("BOTTOM", row.bar, "BOTTOM", 0, -1)

        row:SetScript("OnEnter", function(self)
            self:SetBorderColor(T.accent[1], T.accent[2], T.accent[3], 1)
            local achievement = self.achievement
            if achievement and GameTooltip then
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetText(achievement.name, 1, 0.82, 0.42)
                GameTooltip:AddLine(achievement.description or "", 0.9, 0.9, 0.9, true)
                if self.targetValue and self.targetValue > 1 then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine("Progress: " .. FormatNumber(self.progressValue or 0) .. " / " .. FormatNumber(self.targetValue), 0.4, 0.7, 1)
                end
                GameTooltip:Show()
            end
        end)
        row:SetScript("OnLeave", function(self)
            if self.completed then
                self:SetBorderColor(T.accent[1] * 0.6, T.accent[2] * 0.6, T.accent[3] * 0.6, 1)
            else
                self:SetBorderColor(T.border[1], T.border[2], T.border[3], 1)
            end
            if GameTooltip then GameTooltip:Hide() end
        end)
        rows[index] = row
    end

    local label = Text(list, 11, T.muted, "CENTER")
    label:SetPoint("BOTTOM", list, "BOTTOM", 0, 6)
    local prev = Button(list, "<", 30, 22, function()
        pageNumber = math.max(1, pageNumber - 1)
        refreshers.achievements()
    end)
    prev:SetPoint("BOTTOMLEFT", list, "BOTTOMLEFT", 0, 0)
    local nextButton = Button(list, ">", 30, 22, function()
        pageNumber = pageNumber + 1
        refreshers.achievements()
    end)
    nextButton:SetPoint("BOTTOMRIGHT", list, "BOTTOMRIGHT", 0, 0)

    local function VisibleRows()
        return math.max(1, math.min(MAX_ROWS, math.floor(((list:GetHeight() or 400) - LIST_TOP - 30) / ROW_STEP)))
    end

    refreshers.achievements = function()
        local profile = ForeverPrestigeDB
        local mains, byKey = BuildIndex()

        -- Current selection -> list of achievements and its heading.
        local filtered, heading = ACHIEVEMENTS, "All Achievements"
        local mainInfo = byKey[selMain]
        if selMain ~= "ALL" and not mainInfo then
            selMain, selSub, selThird = "ALL", nil, nil
        end
        if mainInfo then
            heading = mainInfo.key
            local subInfo = selSub and mainInfo.subs[selSub]
            if subInfo then
                heading = mainInfo.key .. "  >  " .. selSub
                local childInfo = selThird and subInfo.children[selThird]
                if childInfo then
                    filtered = childInfo.list
                    heading = heading .. "  >  " .. selThird
                else
                    selThird = nil
                    filtered = subInfo.list
                end
            else
                selSub, selThird = nil, nil
                filtered = (#mainInfo.direct > 0 or #mainInfo.subList == 0) and mainInfo.direct or mainInfo.all
            end
        end

        -- Tree
        local y = 0
        local rowIndex = 0
        local function TreeRow()
            rowIndex = rowIndex + 1
            local row = treeRows[rowIndex]
            if not row then
                row = CreateFrame("Button", nil, treeArea.content)
                row.bg = Tex(row, "BACKGROUND", T.panelHi)
                row.bg:SetAllPoints(row)
                row.bar = Tex(row, "ARTWORK", T.accent)
                row.bar:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
                row.bar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 0)
                row.bar:SetWidth(3)
                OnAccent(function(r, g, b) row.bar:SetVertexColor(r, g, b, 1) end)
                row.label = Text(row, 12, T.text, "LEFT")
                row.label:SetPoint("LEFT", row, "LEFT", 12, 0)
                row.label:SetPoint("RIGHT", row, "RIGHT", -54, 0)
                row.label:SetWordWrap(false)
                row.count = Text(row, 10, T.muted, "RIGHT")
                row.count:SetPoint("RIGHT", row, "RIGHT", -8, 0)
                row:SetScript("OnEnter", function(self) if not self.active then self.bg:SetAlpha(0.7) end end)
                row:SetScript("OnLeave", function(self) if not self.active then self.bg:SetAlpha(0) end end)
                row:SetScript("OnClick", function(self)
                    selMain, selSub, selThird = self.mainKey, self.subKey, self.thirdKey
                    pageNumber = 1
                    treeArea.Reset()
                    refreshers.achievements()
                end)
                treeRows[rowIndex] = row
            end
            return row
        end
        local function Place(row, mainKey, subKey, thirdKey, text, done, total, indent, height, active)
            row.mainKey, row.subKey, row.thirdKey, row.active = mainKey, subKey, thirdKey, active
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", treeArea.content, "TOPLEFT", 0, -y)
            row:SetPoint("TOPRIGHT", treeArea.content, "TOPRIGHT", 0, -y)
            row:SetHeight(height)
            row.label:ClearAllPoints()
            row.label:SetPoint("LEFT", row, "LEFT", 12 + indent, 0)
            row.label:SetPoint("RIGHT", row, "RIGHT", -54, 0)
            row.label:SetText(text)
            row.count:SetText(done .. "/" .. total)
            row.bg:SetAlpha(active and 1 or 0)
            if active then row.bar:Show() else row.bar:Hide() end
            if active then
                row.label:SetTextColor(T.accent[1], T.accent[2], T.accent[3], 1)
            elseif indent > 0 then
                row.label:SetTextColor(T.muted[1] + 0.25, T.muted[2] + 0.25, T.muted[3] + 0.25, 1)
            else
                row.label:SetTextColor(T.text[1], T.text[2], T.text[3], 1)
            end
            row:Show()
            y = y + height
        end
        local totalDone = 0
        for _, a in ipairs(ACHIEVEMENTS) do if profile.achievements[a.id] then totalDone = totalDone + 1 end end
        Place(TreeRow(), "ALL", nil, nil, "All Achievements", totalDone, #ACHIEVEMENTS, 0, 28, selMain == "ALL")
        for _, main in ipairs(mains) do
            Place(TreeRow(), main.key, nil, nil, main.key, main.done, #main.all, 0, 28, selMain == main.key and selSub == nil)
            if selMain == main.key then
                for _, sub in ipairs(main.subList) do
                    Place(TreeRow(), main.key, sub.key, nil, sub.key, sub.done, #sub.list, 14, 24, selSub == sub.key and selThird == nil)
                    if selSub == sub.key then
                        for _, child in ipairs(sub.childList) do
                            Place(TreeRow(), main.key, sub.key, child.key, child.key,
                                child.done, #child.list, 28, 22, selThird == child.key)
                        end
                    end
                end
            end
        end
        for index = rowIndex + 1, #treeRows do treeRows[index]:Hide() end
        treeArea.content:SetHeight(y + 4)
        treeArea.Update()

        local visible = VisibleRows()
        local totalPages = math.max(1, math.ceil(#filtered / visible))
        pageNumber = math.min(pageNumber, totalPages)
        local first = (pageNumber - 1) * visible + 1
        local unlocked = 0
        for _, achievement in ipairs(filtered) do
            if profile.achievements[achievement.id] then unlocked = unlocked + 1 end
        end
        title:SetText(heading)
        summaryBar:SetMinMaxValues(0, math.max(1, #filtered))
        summaryBar:SetValue(unlocked)
        count:SetText(unlocked .. " / " .. #filtered)
        for index, row in ipairs(rows) do
            local achievement = index <= visible and filtered[first + index - 1] or nil
            if achievement then
                local progress = tonumber(GetAchievementProgress(profile, achievement)) or 0
                local target = math.max(1, tonumber(achievement.target) or 1)
                local done = profile.achievements[achievement.id] and true or false
                local icon = achievement.icon
                if type(icon) ~= "string" or icon == ""
                    or icon:find("Interface\\Icons\\Achievement_", 1, true) then
                    icon = ACHIEVEMENT_ICON_FALLBACKS[achievement.category]
                        or CATEGORY_ICONS[achievement.category]
                        or ACHIEVEMENT_ICON_FALLBACKS.Questing
                end
                row.achievement = achievement
                row.completed = done
                row.progressValue = progress
                row.targetValue = target
                row.icon:SetTexture(icon)
                if row.icon.SetDesaturated then row.icon:SetDesaturated(not done) end
                row.icon:SetAlpha(done and 1 or 0.75)
                row.name:SetText(achievement.name)
                row.description:SetText(achievement.description or "")

                local hasNumbers = target > 1
                if done then
                    row.name:SetTextColor(T.accent[1], T.accent[2], T.accent[3], 1)
                    row.stripe:Show()
                    row.iconFrame:SetBorderColor(T.accent[1], T.accent[2], T.accent[3], 1)
                    row:SetBorderColor(T.accent[1] * 0.6, T.accent[2] * 0.6, T.accent[3] * 0.6, 1)
                    row.status:SetText("COMPLETED")
                    row.status:SetTextColor(T.green[1], T.green[2], T.green[3], 1)
                else
                    row.name:SetTextColor(T.text[1], T.text[2], T.text[3], 1)
                    row.stripe:Hide()
                    row.iconFrame:SetBorderColor(T.line[1], T.line[2], T.line[3], 1)
                    row:SetBorderColor(T.border[1], T.border[2], T.border[3], 1)
                    row.status:SetText(hasNumbers and "" or "Not completed")
                    row.status:SetTextColor(T.muted[1], T.muted[2], T.muted[3], 1)
                end

                if hasNumbers then
                    local shown = done and target or math.min(progress, target)
                    row.bar:SetMinMaxValues(0, target)
                    row.bar:SetValue(shown)
                    if done then
                        row.bar:SetStatusBarColor(T.green[1] * 0.85, T.green[2] * 0.85, T.green[3] * 0.85, 1)
                    else
                        row.bar:SetStatusBarColor(PROGRESS_BLUE[1], PROGRESS_BLUE[2], PROGRESS_BLUE[3], 1)
                    end
                    row.count:SetText(FormatNumber(shown) .. " / " .. FormatNumber(target))
                    row.count:SetTextColor(done and T.green[1] or T.accent[1], done and T.green[2] or T.accent[2], done and T.green[3] or T.accent[3], 1)
                    row.bar:Show()
                    row.count:Show()
                else
                    row.bar:Hide()
                    row.count:Hide()
                end
                row:Show()
            else
                row:Hide()
            end
        end
        label:SetText("Page " .. pageNumber .. " / " .. totalPages)
        if pageNumber <= 1 then prev:Disable() else prev:Enable() end
        if pageNumber >= totalPages then nextButton:Disable() else nextButton:Enable() end
    end

    page:SetScript("OnSizeChanged", function()
        if page:IsShown() then refreshers.achievements() end
    end)
end

local function BuildHistoryPage(page)
    local MAX_ROWS = 30
    local ROW_STEP = 32
    local title = Text(page, 13, T.accent, "LEFT")
    title:SetPoint("TOPLEFT", page, "TOPLEFT", 2, -2)
    title:SetText("RECENT XP ACTIVITY")
    OnAccent(function(r, g, b) title:SetTextColor(r, g, b, 1) end)
    local rows = {}
    for index = 1, MAX_ROWS do
        local row = Card(page, 28)
        row:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -28 - (index - 1) * ROW_STEP)
        row:SetPoint("TOPRIGHT", page, "TOPRIGHT", 0, -28 - (index - 1) * ROW_STEP)
        row.source = Text(row, 12, T.text, "LEFT")
        row.source:SetPoint("LEFT", row, "LEFT", 10, 0)
        row.source:SetPoint("RIGHT", row, "RIGHT", -120, 0)
        row.source:SetWordWrap(false)
        row.amount = Text(row, 12, T.green, "RIGHT")
        row.amount:SetPoint("RIGHT", row, "RIGHT", -10, 0)
        rows[index] = row
    end
    local empty = Text(page, 12, T.muted, "CENTER")
    empty:SetPoint("CENTER", page, "CENTER", 0, 0)
    empty:SetText("No Prestige XP earned yet.")

    refreshers.history = function()
        local profile = ForeverPrestigeDB
        local visible = math.max(1, math.min(MAX_ROWS, math.floor(((page:GetHeight() or 300) - 28) / ROW_STEP)))
        for index, row in ipairs(rows) do
            local entry = index <= visible and profile.history[index] or nil
            if entry then
                local source = entry.source or "Unknown"
                if entry.targetName and entry.targetName ~= "" then
                    source = source .. " |cffd4a84b- " .. entry.targetName .. "|r"
                end
                row.source:SetText(source .. "  |cff777777" .. (entry.time or "") .. "|r")
                row.amount:SetText("+" .. FormatNumber(entry.amount) .. " XP")
                row:Show()
            else
                row:Hide()
            end
        end
        if #profile.history == 0 then empty:Show() else empty:Hide() end
    end
    page:SetScript("OnSizeChanged", function()
        if page:IsShown() then refreshers.history() end
    end)
end

local function BuildStatisticsPage(page)
    local title = Text(page, 13, T.accent, "LEFT")
    title:SetPoint("TOPLEFT", page, "TOPLEFT", 2, -2)
    title:SetText("YOUR ADVENTURING RECORD")
    OnAccent(function(r, g, b) title:SetTextColor(r, g, b, 1) end)

    local defs = {
        { "Unique quests", function(p) return p.completedQuests end },
        { "Total kills", function(p) return p.stats.kills end },
        { "Normal kills", function(p) return p.stats.normalKills end },
        { "Elite kills", function(p) return p.stats.eliteKills end },
        { "Rare kills", function(p) return p.stats.rareKills end },
        { "Rare elite kills", function(p) return p.stats.rareEliteKills end },
        { "World boss kills", function(p) return p.stats.worldBossKills end },
        { "Zones visited", function(p) return p.stats.visitedZones end },
    }
    local cards = {}
    for index, def in ipairs(defs) do
        cards[index] = StatCard(page, def[1])
    end
    Grid(page, cards, 2, -30, 8, 66)
    refreshers.statistics = function()
        local profile = ForeverPrestigeDB
        for index, def in ipairs(defs) do
            cards[index].value:SetText(FormatNumber(def[2](profile) or 0))
        end
    end
end

local function BuildWindow()
    local settings = S()
    local frame = CreateFrame("Frame", "ForeverPrestigeMainWindow", UIParent)
    uiFrame = frame
    RegisterForEscape("ForeverPrestigeMainWindow")
    frame:SetSize(tonumber(settings.windowW) or 700, tonumber(settings.windowH) or 560)
    frame:SetScale(Opt("uiScale", 1))
    local point = settings.windowPoint
    if type(point) == "table" and point[1] then
        frame:SetPoint(point[1], UIParent, point[2] or point[1], point[3] or 0, point[4] or 0)
    else
        frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    end
    -- Keep the addon window above game HUD frames and stale addon widgets.
    -- Child controls inherit this level and remain reachable by mouse input.
    frame:SetFrameStrata("FULLSCREEN_DIALOG")
    frame:SetFrameLevel((UIParent:GetFrameLevel() or 0) + 100)
    frame:SetClampedToScreen(true)
    frame:SetResizable(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    if frame.SetResizeBounds then
        frame:SetResizeBounds(640, 460, 1200, 900)
    elseif frame.SetMinResize then
        frame:SetMinResize(640, 460)
        if frame.SetMaxResize then frame:SetMaxResize(1200, 900) end
    end

    frame.bg = Tex(frame, "BACKGROUND", T.bg)
    frame.bg:SetAllPoints(frame)
    frame.bg:SetAlpha(windowAlpha)
    AddBorder(frame, T.border, 1)
    frame:SetBorderColor(0, 0, 0, 1)

    -- Header
    local header = Tex(frame, "BORDER", T.panel)
    header:SetPoint("TOPLEFT", frame, "TOPLEFT", 1, -1)
    header:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -1, -1)
    header:SetHeight(44)
    local accentLine = Tex(frame, "ARTWORK", T.accent)
    accentLine:SetPoint("TOPLEFT", frame, "TOPLEFT", 1, -1)
    accentLine:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -1, -1)
    accentLine:SetHeight(2)
    OnAccent(function(r, g, b) accentLine:SetVertexColor(r, g, b, 1) end)

    local logo = frame:CreateTexture(nil, "ARTWORK")
    logo:SetTexture("Interface\\AddOns\\ForeverPrestige\\icon.tga")
    logo:SetSize(22, 22)
    logo:SetPoint("TOPLEFT", frame, "TOPLEFT", 13, -11)

    local title = Text(frame, 16, T.accent, "LEFT")
    title:SetPoint("TOPLEFT", frame, "TOPLEFT", 42, -14)
    title:SetText("FOREVER PRESTIGE")
    OnAccent(function(r, g, b) title:SetTextColor(r, g, b, 1) end)
    local version = Text(frame, 10, T.muted, "LEFT")
    version:SetPoint("LEFT", title, "RIGHT", 10, -2)
    local versionText = (_G.GetAddOnMetadata and GetAddOnMetadata("ForeverPrestige", "Version"))
        or (C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata("ForeverPrestige", "Version"))
    version:SetText(versionText and ("v" .. versionText) or "")

    local close = CreateFrame("Button", nil, frame)
    close:SetSize(28, 28)
    close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -8, -8)
    close.label = Text(close, 18, T.muted, "CENTER")
    close.label:SetPoint("CENTER", close, "CENTER", 0, 1)
    close.label:SetText("x")
    close:SetScript("OnEnter", function(self) self.label:SetTextColor(1, 0.35, 0.35, 1) end)
    close:SetScript("OnLeave", function(self) self.label:SetTextColor(T.muted[1], T.muted[2], T.muted[3], 1) end)
    close:SetScript("OnClick", function() frame:Hide() end)

    frame:SetScript("OnDragStart", function(self) self:StartMoving() end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p1, _, p2, x, y = self:GetPoint()
        S().windowPoint = { p1, p2, x, y }
    end)

    -- Tabs
    local tabBar = CreateFrame("Frame", nil, frame)
    tabBar:SetPoint("TOPLEFT", frame, "TOPLEFT", 1, -45)
    tabBar:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -1, -45)
    tabBar:SetHeight(30)
    tabBar.bg = Tex(tabBar, "BACKGROUND", { 0.065, 0.068, 0.080, 1 })
    tabBar.bg:SetAllPoints(tabBar)
    tabBar.line = Tex(tabBar, "BORDER", T.line)
    tabBar.line:SetPoint("BOTTOMLEFT", tabBar, "BOTTOMLEFT", 0, 0)
    tabBar.line:SetPoint("BOTTOMRIGHT", tabBar, "BOTTOMRIGHT", 0, 0)
    tabBar.line:SetHeight(1)

    local TABS = {
        { key = "overview", label = "Overview" },
        { key = "achievements", label = "Achievements" },
        { key = "history", label = "XP History" },
        { key = "statistics", label = "Statistics" },
        { key = "settings", label = "Settings" },
    }
    local previousTab
    for _, info in ipairs(TABS) do
        local tab = CreateFrame("Button", nil, tabBar)
        tab:SetHeight(30)
        tab.label = Text(tab, 12, T.muted, "CENTER")
        tab.label:SetPoint("CENTER", tab, "CENTER", 0, 0)
        tab.label:SetText(info.label)
        tab:SetWidth((tab.label:GetStringWidth() or 60) + 32)
        if previousTab then
            tab:SetPoint("LEFT", previousTab, "RIGHT", 0, 0)
        else
            tab:SetPoint("LEFT", tabBar, "LEFT", 8, 0)
        end
        tab.underline = Tex(tab, "ARTWORK", T.accent)
        tab.underline:SetPoint("BOTTOMLEFT", tab, "BOTTOMLEFT", 0, 0)
        tab.underline:SetPoint("BOTTOMRIGHT", tab, "BOTTOMRIGHT", 0, 0)
        tab.underline:SetHeight(2)
        tab.underline:Hide()
        OnAccent(function(r, g, b) tab.underline:SetVertexColor(r, g, b, 1) end)
        tab:SetScript("OnEnter", function(self)
            if not self.selected then self.label:SetTextColor(T.text[1], T.text[2], T.text[3], 1) end
        end)
        tab:SetScript("OnLeave", function(self)
            if not self.selected then self.label:SetTextColor(T.muted[1], T.muted[2], T.muted[3], 1) end
        end)
        tab:SetScript("OnClick", function() ShowTab(info.key) end)
        tabButtons[info.key] = tab
        previousTab = tab
    end

    -- Pages
    for _, info in ipairs(TABS) do
        local page = CreateFrame("Frame", nil, frame)
        page:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -88)
        page:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -16, 16)
        page:Hide()
        pagesByKey[info.key] = page
    end
    BuildOverviewPage(pagesByKey.overview)
    BuildAchievementsPage(pagesByKey.achievements)
    BuildHistoryPage(pagesByKey.history)
    BuildStatisticsPage(pagesByKey.statistics)
    BuildSettingsPage(pagesByKey.settings)

    -- Resize grip
    local grip = CreateFrame("Button", nil, frame)
    grip:SetSize(16, 16)
    grip:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)
    grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
    grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
    grip:SetFrameLevel(frame:GetFrameLevel() + 20)
    grip:SetScript("OnMouseDown", function() frame:StartSizing("BOTTOMRIGHT") end)
    grip:SetScript("OnMouseUp", function()
        frame:StopMovingOrSizing()
        S().windowW, S().windowH = frame:GetWidth(), frame:GetHeight()
    end)

    frame:SetScript("OnHide", CloseMenu)
    ShowTab("overview")
    return frame
end

local function RefreshActive()
    if refreshers[activeTab] then refreshers[activeTab]() end
end

OpenPrestigeUI = function(tab, toggle)
    if not uiFrame then
        local settings = S()
        windowAlpha = Opt("uiAlpha", 0.97)
        fontDelta = Opt("uiFontDelta", 0)
        local savedUIFont = tonumber(settings.uiFont) and XP_FONTS[tonumber(settings.uiFont)]
        if savedUIFont then T.fontPath = savedUIFont.path end
        if settings.uiAccentR and settings.uiAccentG and settings.uiAccentB then
            T.accent[1], T.accent[2], T.accent[3] = settings.uiAccentR, settings.uiAccentG, settings.uiAccentB
        end
        BuildWindow()
        CreatePrestigeHUD()
    elseif toggle and uiFrame:IsShown() and not tab then
        uiFrame:Hide()
        return
    end
    uiFrame:Show()
    if tab then
        ShowTab(tab)
    end
    RefreshActive()
    if UI.CreateMinimapButton then UI.CreateMinimapButton() end
end

-- Native draggable minimap icon. No LibDBIcon dependency is required.
UI.UpdateMinimapButton = function()
    local button = UI.minimapButton
    if not button or not Minimap then return end
    local settings = S()
    button:UpdatePosition(tonumber(settings.minimapButtonAngle) or 45)
    if settings.showMinimapButton ~= false then
        button:Show()
    else
        button:Hide()
    end
end

UI.CreateMinimapButton = function()
    if not Minimap or not CreateFrame then return end
    local button = UI.minimapButton
    if not button then
        button = CreateFrame("Button", "ForeverPrestigeMinimapButton", Minimap)
        button:SetSize(32, 32)
        button:SetFrameStrata("MEDIUM")
        button:SetFrameLevel((Minimap:GetFrameLevel() or 1) + 8)
        button:SetMovable(true)
        button:EnableMouse(true)
        button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        button:RegisterForDrag("LeftButton")
        if button.SetClampedToScreen then button:SetClampedToScreen(true) end

        button.icon = button:CreateTexture(nil, "BACKGROUND")
        button.icon:SetTexture("Interface\\AddOns\\ForeverPrestige\\icon.tga")
        button.icon:SetPoint("TOPLEFT", button, "TOPLEFT", 6, -6)
        button.icon:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -6, 6)
        button.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        button.border = button:CreateTexture(nil, "OVERLAY")
        button.border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
        button.border:SetAllPoints(button)

        button.highlight = button:CreateTexture(nil, "HIGHLIGHT")
        button.highlight:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
        if button.highlight.SetBlendMode then button.highlight:SetBlendMode("ADD") end
        button.highlight:SetAllPoints(button)

        button.UpdatePosition = function(self, angle)
            angle = tonumber(angle) or 45
            local radius = (tonumber(Minimap:GetWidth()) or 140) * 0.5 + 5
            local radians = math.rad(angle)
            self:ClearAllPoints()
            self:SetPoint("CENTER", Minimap, "CENTER",
                math.cos(radians) * radius, math.sin(radians) * radius)
            self.currentAngle = angle
        end

        button:SetScript("OnClick", function(self, mouseButton)
            -- A drag may also produce a click event on some client builds.
            if self.dragStoppedAt and GetTime and GetTime() - self.dragStoppedAt < 0.3 then
                return
            end
            if mouseButton == "RightButton" then
                OpenPrestigeUI("settings")
            else
                OpenPrestigeUI(nil, true)
            end
        end)
        button:SetScript("OnEnter", function(self)
            if not GameTooltip then return end
            GameTooltip:SetOwner(self, "ANCHOR_LEFT")
            GameTooltip:SetText("ForeverPrestige")
            GameTooltip:AddLine("Left-click: open or close", 1, 1, 1)
            GameTooltip:AddLine("Right-click: settings", 1, 1, 1)
            GameTooltip:AddLine("Drag: move minimap button", 0.75, 0.75, 0.75)
            GameTooltip:Show()
        end)
        button:SetScript("OnLeave", function()
            if GameTooltip then GameTooltip:Hide() end
        end)
        button:SetScript("OnDragStart", function(self)
            if not GetCursorPosition then return end
            self:SetScript("OnUpdate", function(widget)
                local cursorX, cursorY = GetCursorPosition()
                local centerX, centerY = Minimap:GetCenter()
                local scale = Minimap:GetEffectiveScale() or 1
                local dx = cursorX - (centerX or 0) * scale
                local dy = cursorY - (centerY or 0) * scale
                local angle = math.deg(math.atan2(dy, dx))
                widget:UpdatePosition(angle)
            end)
        end)
        button:SetScript("OnDragStop", function(self)
            self:SetScript("OnUpdate", nil)
            S().minimapButtonAngle = self.currentAngle or tonumber(S().minimapButtonAngle) or 45
            self.dragStoppedAt = GetTime and GetTime() or 0
            UI.UpdateMinimapButton()
        end)

        UI.minimapButton = button
    end

    UI.UpdateMinimapButton()
end

RefreshPrestigeUI = function(progressOnly)
    UpdatePrestigeHUD(progressOnly == true)
    if uiFrame and uiFrame:IsShown() then
        local refreshOK, refreshError = pcall(RefreshActive)
        if not refreshOK then
            local diagnostics = XP_FLOATING_FRAMES.diagnostics
            diagnostics.uiErrors = diagnostics.uiErrors + 1
            diagnostics.lastUIError = tostring(refreshError)
        end
    end
end

end -- do (user interface)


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
        Print("/prestige ui  (toggle window)")
        Print("/prestige config  (open settings)")
        Print("/prestige status")
        Print("/prestige achievements")
        Print("/prestige history")
        Print("/prestige add 100")
        Print("/prestige test status")
        Print("/prestige test kill normal|elite|rare|rareelite|worldboss")
        Print("/prestige debug kills | xp")
        return
    end

    if command == "ui" then
        local success, errorMessage = pcall(OpenPrestigeUI, nil, true)

        if not success then
            Print("UI error: " .. tostring(errorMessage))
        end

    elseif command == "config" or command == "settings" or command == "options" then
        local success, errorMessage = pcall(OpenPrestigeUI, "settings")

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
        elseif debugCommand == "xp" then
            local d = XP_FLOATING_FRAMES.diagnostics
            local profile = ForeverPrestigeDB
            local settings = profile.settings or {}
            local required = GetRequiredXP((tonumber(profile.prestigeLevel) or 0) + 1)
            Print("----- XP PIPELINE DIAGNOSTICS -----")
            Print("Player level: " .. tostring(UnitLevel("player")) .. " | addon initialized: " .. tostring(addonInitialized))
            Print("Prestige: " .. tostring(profile.prestigeLevel) .. " | XP: " .. tostring(profile.currentXP) .. " / " .. tostring(required))
            Print("Award calls: " .. d.awards .. " | total XP awarded: " .. d.totalAwarded)
            Print("Last award: +" .. d.lastAmount .. " from " .. d.lastSource .. " at " .. d.lastAwardAt)
            Print("Quest events: COMPLETE " .. d.questCompleteEvents .. " | TURNED_IN " .. d.questTurnedInEvents .. " | last quest XP " .. d.lastQuestXP)
            Print("Kill events received: PARTY_KILL " .. d.receivedPartyKillEvents .. " | UNIT_DIED " .. d.receivedUnitDiedEvents)
            Print("Other kill events: TARGET_DIED " .. d.receivedTargetDiedEvents .. " | UNIT_FLAGS " .. d.receivedUnitFlagsEvents)
            Print("Registered: PARTY_KILL " .. tostring(eventFrame:IsEventRegistered("PARTY_KILL"))
                .. " | UNIT_DIED " .. tostring(eventFrame:IsEventRegistered("UNIT_DIED"))
                .. " | QUEST_TURNED_IN " .. tostring(eventFrame:IsEventRegistered("QUEST_TURNED_IN")))
            Print("HUD bar: " .. tostring(PRESTIGE_HUD.bar ~= nil) .. " | prestige orb: " .. tostring(PRESTIGE_HUD.level ~= nil)
                .. " | XP bar enabled: " .. tostring(settings.showPrestigeXPBar))
            Print("Floating enabled: " .. tostring(settings.showFloatingXP) .. " | mode: " .. tostring(settings.xpDisplayMode))
            Print("Errors: HUD " .. d.hudErrors .. " | floating " .. d.floatingErrors .. " | UI " .. d.uiErrors .. " | handlers " .. d.handlerErrors)
            if d.lastHUDError ~= "None" then Print("Last HUD error: " .. d.lastHUDError) end
            if d.lastFloatingError ~= "None" then Print("Last floating error: " .. d.lastFloatingError) end
            if d.lastUIError ~= "None" then Print("Last UI error: " .. d.lastUIError) end
            if d.lastHandlerError ~= "None" then Print("Last handler error: " .. d.lastHandlerError) end
        else
            Print("Usage: /prestige debug kills | xp")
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
                (tonumber(profile.testQuestCounter) or 0) + 1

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
    if IsSecretValue(name) or IsSecretValue(realm) then return nil end
    if type(name) ~= "string" or name == "" then return nil end
    local fullName = name
    if type(realm) == "string" and realm ~= "" then
        fullName = fullName .. "-" .. realm
    end
    return string.lower(fullName)
end

local function GetUnitPlayerKey(unit)
    if type(UnitName) ~= "function" then return nil end
    local ok, name, realm = pcall(UnitName, unit)
    if not ok then return nil end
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
    local ok, name, realm = pcall(UnitName, unit)
    if not ok or IsSecretValue(name) or IsSecretValue(realm)
        or type(name) ~= "string" or name == "" then
        return
    end
    local target = name
    if type(realm) == "string" and realm ~= "" then target = name .. "-" .. realm end
    SendPrestigeAddonMessage("Q", target)
end

local function FindPrestigeTooltipLine(tooltip)
    if not tooltip or type(tooltip.GetName) ~= "function"
        or type(tooltip.NumLines) ~= "function" then return nil end
    local ok, name = pcall(tooltip.GetName, tooltip)
    if not ok or IsSecretValue(name) or type(name) ~= "string" or name == "" then return nil end
    local countOK, count = pcall(tooltip.NumLines, tooltip)
    if not countOK or IsSecretValue(count) then return nil end
    for index = 1, math.min(tonumber(count) or 0, 100) do
        local line = _G[name .. "TextLeft" .. index]
        if line and type(line.GetText) == "function" then
            local textOK, lineText = pcall(line.GetText, line)
            if textOK and not IsSecretValue(lineText) and type(lineText) == "string"
                and lineText:find("Prestige Level:", 1, true) then
                return line, lineText
            end
        end
    end
    return nil
end

local function AddPrestigeLevelToTooltip(tooltip, unit, knownPlayerKey)
    if not tooltip or not unit or IsSecretValue(unit) then return end
    if not GetNotificationSettings().showPrestigeLevelTooltip then return end

    -- The exact player token is authoritative. Some Forever client builds
    -- expose restricted UnitExists/UnitIsPlayer values even on the local frame.
    local isSelf = unit == "player"
    if not isSelf and type(UnitIsUnit) == "function" then
        local sameOK, same = pcall(UnitIsUnit, unit, "player")
        isSelf = sameOK and not IsSecretValue(same) and same == true
    end

    if not isSelf then
        if type(UnitExists) ~= "function" or type(UnitIsPlayer) ~= "function" then return end
        local existsOK, exists = pcall(UnitExists, unit)
        if not existsOK or IsSecretValue(exists) or not exists then return end
        local playerOK, isPlayer = pcall(UnitIsPlayer, unit)
        if not playerOK or IsSecretValue(isPlayer) or not isPlayer then return end
    end

    local existingLine = FindPrestigeTooltipLine(tooltip)

    local key
    if not isSelf then
        key = knownPlayerKey or GetUnitPlayerKey(unit)
        if not key then return end
        -- Keep the readable identity captured when the tooltip first appeared.
        -- UnitName can become restricted before the addon-message reply arrives.
        tooltip.__foreverPrestigeCurrentPlayerKey = key
    else
        tooltip.__foreverPrestigeCurrentPlayerKey = nil
    end
    tooltip.__foreverPrestigeCurrentUnit = unit

    local line
    if isSelf then
        local profile = type(ForeverPrestigeDB) == "table" and ForeverPrestigeDB or {}
        line = "Prestige Level: |cffffd36b" .. FormatNumber(tonumber(profile.prestigeLevel) or 0) .. "|r"
    else
        local peer = PRESTIGE_PEERS[key]
        if not peer then
            for peerKey, peerData in pairs(PRESTIGE_PEERS) do
                if PlayerKeysMatch(peerKey, key) then peer = peerData break end
            end
        end
        if peer then
            line = "Prestige Level: |cffffd36b" .. FormatNumber(tonumber(peer.level) or 0) .. "|r"
        else
            line = "Prestige Level: |cff888888waiting for addon data...|r"
            RequestPeerPrestige(unit, key)
        end
    end

    if existingLine then
        if type(existingLine.SetText) == "function" then
            pcall(existingLine.SetText, existingLine, line)
        end
        return
    end
    if type(tooltip.AddLine) == "function" then
        pcall(tooltip.AddLine, tooltip, line)
    end
end

local function RefreshPrestigeTooltipForSender(sender)
    if not GetNotificationSettings().showPrestigeLevelTooltip then return end
    if not GameTooltip or type(GameTooltip.IsShown) ~= "function" then return end
    local shownOK, shown = pcall(GameTooltip.IsShown, GameTooltip)
    if not shownOK or not shown then return end
    local unit = GameTooltip.__foreverPrestigeCurrentUnit
    if not unit and type(GameTooltip.GetUnit) == "function" then
        local unitOK, _, currentUnit = pcall(GameTooltip.GetUnit, GameTooltip)
        if unitOK and not IsSecretValue(currentUnit) and type(currentUnit) == "string" then
            unit = currentUnit
        end
    end
    if not unit or IsSecretValue(unit) then return end

    -- Prefer the identity captured when the tooltip was first built. Re-reading
    -- UnitName here can fail on clients that restrict it after the first frame.
    local key = GameTooltip.__foreverPrestigeCurrentPlayerKey or GetUnitPlayerKey(unit)
    if not PlayerKeysMatch(key, sender) then return end

    local senderKey = NormalizePlayerKey(sender)
    local peer = senderKey and PRESTIGE_PEERS[senderKey]
    if not peer then
        for peerKey, peerData in pairs(PRESTIGE_PEERS) do
            if PlayerKeysMatch(peerKey, sender) then peer = peerData break end
        end
    end
    if not peer then return end

    GameTooltip.__foreverPrestigeCurrentUnit = unit
    GameTooltip.__foreverPrestigeCurrentPlayerKey = key
    local line = "Prestige Level: |cffffd36b" .. FormatNumber(tonumber(peer.level) or 0) .. "|r"
    local existingLine = FindPrestigeTooltipLine(GameTooltip)
    if existingLine and type(existingLine.SetText) == "function" then
        pcall(existingLine.SetText, existingLine, line)
    else
        pcall(AddPrestigeLevelToTooltip, GameTooltip, unit, key)
    end
end

local function InstallPrestigeTooltipSharing()
    local register = C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix or RegisterAddonMessagePrefix
    if type(register) == "function" then pcall(register, PRESTIGE_COMM_PREFIX) end
    if not GameTooltip or type(GameTooltip.HookScript) ~= "function" then return end
    if GameTooltip.__foreverPrestigeTooltipHooksInstalled then
        -- Reassert the safe state on reloads where this frame may have been
        -- touched by another UI component after the original installation.
        if type(GameTooltip.EnableMouse) == "function" then
            pcall(GameTooltip.EnableMouse, GameTooltip, false)
        end
        return
    end

    -- GameTooltip sits directly over the unit nameplate under the cursor.
    -- It is informational only; it must never receive mouse input. Apply this
    -- regardless of unit type or the optional Prestige text setting, because
    -- UnitExists/UnitIsPlayer may be restricted for party/raid nameplates.
    local function MakeTooltipClickThrough(tooltip)
        if tooltip and type(tooltip.EnableMouse) == "function" then
            pcall(tooltip.EnableMouse, tooltip, false)
        end
    end
    MakeTooltipClickThrough(GameTooltip)
    local showHookOK = pcall(GameTooltip.HookScript, GameTooltip, "OnShow", MakeTooltipClickThrough)

    -- Do not restore the old mouse-enabled state on OnHide. That state is what
    -- allowed the tooltip to intercept a later click on a player nameplate.
    local hideHookOK = pcall(GameTooltip.HookScript, GameTooltip, "OnHide", function(tooltip)
        tooltip.__foreverPrestigeCurrentUnit = nil
        tooltip.__foreverPrestigeCurrentPlayerKey = nil
        MakeTooltipClickThrough(tooltip)
    end)
    GameTooltip.__foreverPrestigeMouseRestoreHooked = showHookOK

    -- Add the line once, immediately after Blizzard has populated the unit
    -- tooltip. No per-frame polling, no tooltip Show(), and no SetUnit rebuilds.
    local function CaptureTooltipUnit(tooltip, unit)
        if not tooltip then return end
        -- Reassert click-through before attempting to interpret restricted
        -- unit tokens; even non-player and unreadable tooltips must pass clicks.
        MakeTooltipClickThrough(tooltip)
        if IsSecretValue(unit) or type(unit) ~= "string" then return end
        tooltip.__foreverPrestigeCurrentUnit = unit
        tooltip.__foreverPrestigeCurrentPlayerKey = nil
        if not GetNotificationSettings().showPrestigeLevelTooltip then return end
        pcall(AddPrestigeLevelToTooltip, tooltip, unit)
    end

    -- The local PlayerFrame is not guaranteed to call GameTooltip:SetUnit
    -- with a readable "player" token on every Forever UI build. Hook its
    -- hover path explicitly and use the literal local unit token, bypassing
    -- restricted unit-identity checks used for other players.
    local function AddLocalPlayerFrameTooltip()
        if not GetNotificationSettings().showPrestigeLevelTooltip then return end
        local tooltip = GameTooltip
        if not tooltip or type(tooltip.IsShown) ~= "function" then return end
        local shownOK, shown = pcall(tooltip.IsShown, tooltip)
        if not shownOK or not shown then return end
        MakeTooltipClickThrough(tooltip)
        pcall(AddPrestigeLevelToTooltip, tooltip, "player")
    end

    local function HookLocalPlayerFrame(frame)
        if not frame or type(frame.HookScript) ~= "function"
            or frame.__foreverPrestigeLocalTooltipHooked then return end
        local ok = pcall(frame.HookScript, frame, "OnEnter", AddLocalPlayerFrameTooltip)
        if ok then frame.__foreverPrestigeLocalTooltipHooked = true end
    end

    HookLocalPlayerFrame(_G.PlayerFrame)
    HookLocalPlayerFrame(_G.PlayerFrameHealthBar)
    HookLocalPlayerFrame(_G.PlayerFrameManaBar)
    HookLocalPlayerFrame(_G.PlayerFramePortrait)

    local hookOK = false
    if type(hooksecurefunc) == "function" and type(GameTooltip.SetUnit) == "function" then
        hookOK = pcall(hooksecurefunc, GameTooltip, "SetUnit", CaptureTooltipUnit)
    end
    if hookOK then
        GameTooltip.__foreverPrestigeTooltipHooksInstalled = true
    elseif type(Print) == "function" then
        pcall(Print, "Prestige tooltip sharing unavailable on this client.")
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

        stage = "data achievement registration"
        if type(ForeverPrestigeData) == "table"
            and type(ForeverPrestigeData.AttachAchievements) == "function" then
            ForeverPrestigeData.AttachAchievements(ACHIEVEMENTS)
        end

        stage = "quest location catalog"
        BuildQuestLocationCatalog(ForeverPrestigeDB)

        stage = "font list"
        pcall(XP_FONTS.extend)

        stage = "Prestige HUD"
        local hudOK, hudError = pcall(CreatePrestigeHUD)
        if not hudOK then Print("Prestige HUD unavailable: " .. tostring(hudError)) end

        stage = "Prestige progress"
        ReconcilePrestigeProgress(ForeverPrestigeDB)

        stage = "zone tracking"
        RegisterVisitedZone()

        stage = "legacy achievements"
        ImportNativeLegacyAchievements()

        stage = "quest synchronization"
        SyncCompletedQuests()

        stage = "tooltip sharing"
        local tooltipOK, tooltipError = pcall(InstallPrestigeTooltipSharing)
        if not tooltipOK then Print("Prestige tooltip sharing unavailable: " .. tostring(tooltipError)) end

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
    if XP_FLOATING_FRAMES.SetNameplatePositionSampling then XP_FLOATING_FRAMES.SetNameplatePositionSampling() end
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
        pcall(NAMEPLATE_GUID_NAME_CACHE.CacheVisiblePositions)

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
        XP_FLOATING_FRAMES.diagnostics.questCompleteEvents =
            XP_FLOATING_FRAMES.diagnostics.questCompleteEvents + 1
        if UnitLevel("player") >= 60 then
            local captureOK, captureError = pcall(CaptureQuestRewardXP)
            if not captureOK then
                XP_FLOATING_FRAMES.diagnostics.lastHandlerError =
                    "CaptureQuestRewardXP: " .. tostring(captureError)
            end
        end
        return

    elseif event == "QUEST_TURNED_IN" then
        XP_FLOATING_FRAMES.diagnostics.questTurnedInEvents =
            XP_FLOATING_FRAMES.diagnostics.questTurnedInEvents + 1
        local questID, xpReward = ...

        if not questID then
            Print("Quest event received without a quest ID.")
            return
        end

        local questXP = 0
        if UnitLevel("player") >= 60 then
            questXP = GetQuestPrestigeXP(questID, xpReward)
        else
            QUEST_REWARD_XP_CACHE[questID] = nil
        end
        XP_FLOATING_FRAMES.diagnostics.lastQuestXP = questXP
        local registerOK, registered = pcall(
            RegisterQuest, ForeverPrestigeDB, questID, questXP
        )
        if not registerOK then
            XP_FLOATING_FRAMES.diagnostics.handlerErrors =
                XP_FLOATING_FRAMES.diagnostics.handlerErrors + 1
            XP_FLOATING_FRAMES.diagnostics.lastHandlerError =
                "RegisterQuest: " .. tostring(registered)
            Print("Quest tracking error: " .. tostring(registered))
            return
        end

        if registered then
            if questXP > 0 then
                Print("Unique quest recorded: +" .. questXP .. " Prestige XP.")
            else
                Print("Unique quest recorded, but the client did not expose its base XP reward.")
            end
        end

    elseif event == "PARTY_KILL" then
        local diagnostics = XP_FLOATING_FRAMES.diagnostics
        diagnostics.receivedPartyKillEvents = diagnostics.receivedPartyKillEvents + 1
        local attackerGUID, targetGUID = ...
        local handlerOK, handlerError = pcall(HandlePartyKill, attackerGUID, targetGUID)
        if not handlerOK then
            diagnostics.handlerErrors = diagnostics.handlerErrors + 1
            diagnostics.lastHandlerError = "PARTY_KILL: " .. tostring(handlerError)
            Print("Kill XP handler error: " .. tostring(handlerError))
        end

    elseif event == "UNIT_DIED" then
        local diagnostics = XP_FLOATING_FRAMES.diagnostics
        diagnostics.receivedUnitDiedEvents = diagnostics.receivedUnitDiedEvents + 1
        local targetGUID = ...
        local handlerOK, handlerError = pcall(HandleUnitDied, targetGUID)
        if not handlerOK then
            diagnostics.handlerErrors = diagnostics.handlerErrors + 1
            diagnostics.lastHandlerError = "UNIT_DIED: " .. tostring(handlerError)
            Print("Kill XP handler error: " .. tostring(handlerError))
        end
    elseif event == "PLAYER_TARGET_DIED" then
        local diagnostics = XP_FLOATING_FRAMES.diagnostics
        diagnostics.receivedTargetDiedEvents = diagnostics.receivedTargetDiedEvents + 1
        local handlerOK, handlerError = pcall(HandlePlayerTargetDied)
        if not handlerOK then
            diagnostics.handlerErrors = diagnostics.handlerErrors + 1
            diagnostics.lastHandlerError = "PLAYER_TARGET_DIED: " .. tostring(handlerError)
            Print("Kill XP handler error: " .. tostring(handlerError))
        end
    elseif event == "UNIT_FLAGS" then
        local diagnostics = XP_FLOATING_FRAMES.diagnostics
        diagnostics.receivedUnitFlagsEvents = diagnostics.receivedUnitFlagsEvents + 1
        local unit = ...
        local handlerOK, handlerError = pcall(HandleUnitFlags, unit)
        if not handlerOK then
            diagnostics.handlerErrors = diagnostics.handlerErrors + 1
            diagnostics.lastHandlerError = "UNIT_FLAGS: " .. tostring(handlerError)
            Print("Kill XP handler error: " .. tostring(handlerError))
        end
    end
end)

-- The nameplate sampler is attached only while floating XP is enabled in NAMEPLATE mode.
-- This avoids an otherwise permanent per-frame OnUpdate callback in the normal fixed-position mode.
XP_FLOATING_FRAMES.UpdateNameplatePositions = function(self, elapsed)
    self.__foreverPrestigePositionElapsed =
        (self.__foreverPrestigePositionElapsed or 0) + (tonumber(elapsed) or 0)
    if self.__foreverPrestigePositionElapsed < 0.12 then return end
    self.__foreverPrestigePositionElapsed = 0
    pcall(NAMEPLATE_GUID_NAME_CACHE.CacheVisiblePositions)
end

XP_FLOATING_FRAMES.SetNameplatePositionSampling = function()
    if not eventFrame then return end
    local settings = type(ForeverPrestigeDB) == "table" and ForeverPrestigeDB.settings
    local shouldSample = type(settings) == "table"
        and settings.xpDisplayMode == "NAMEPLATE"
        and settings.showFloatingXP ~= false

    if shouldSample then
        eventFrame:SetScript("OnUpdate", XP_FLOATING_FRAMES.UpdateNameplatePositions)
    else
        eventFrame:SetScript("OnUpdate", nil)
        eventFrame.__foreverPrestigePositionElapsed = 0
    end
end

XP_FLOATING_FRAMES.SetNameplatePositionSampling()

-- =========================================================
-- INITIALIZATION
-- =========================================================
-- SavedVariables and the player UI are initialized at PLAYER_LOGIN above,
-- after the client has finished loading the character's persisted profile.
