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
        category = "Questing",
        name = "First Steps",
        description = "Complete your first unique quest.",
        type = "stat",
        stat = "completedQuests",
        target = 1,
        reward = 100,
    },
    {
        id = "QUEST_100",
        category = "Questing",
        name = "Quest Novice",
        description = "Complete 100 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 100,
        reward = 250,
    },
    {
        id = "QUEST_250",
        category = "Questing",
        name = "Quest Adventurer",
        description = "Complete 250 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 250,
        reward = 500,
    },
    {
        id = "QUEST_500",
        category = "Questing",
        name = "Quest Veteran",
        description = "Complete 500 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 500,
        reward = 1000,
    },
    {
        id = "QUEST_1000",
        category = "Questing",
        name = "Quest Expert",
        description = "Complete 1,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 1000,
        reward = 2000,
    },
    {
        id = "QUEST_2000",
        category = "Questing",
        name = "Quest Master",
        description = "Complete 2,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 2000,
        reward = 3500,
    },
    {
        id = "QUEST_3500",
        category = "Questing",
        name = "Quest Champion",
        description = "Complete 3,500 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 3500,
        reward = 5000,
    },
    {
        id = "QUEST_5000",
        category = "Questing",
        name = "Quest Legend",
        description = "Complete 5,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 5000,
        reward = 7500,
    },
    {
        id = "QUEST_6000",
        category = "Questing",
        name = "Loremaster of Forever",
        description = "Complete 6,000 unique quests.",
        type = "stat",
        stat = "completedQuests",
        target = 6000,
        reward = 10000,
    },

    -- PRESTIGE
    {
        id = "PRESTIGE_1",
        category = "Prestige",
        name = "The Beginning",
        description = "Reach Prestige 1.",
        type = "prestige",
        target = 1,
        reward = 250,
    },
    {
        id = "PRESTIGE_10",
        category = "Prestige",
        name = "Rising Star",
        description = "Reach Prestige 10.",
        type = "prestige",
        target = 10,
        reward = 500,
    },
    {
        id = "PRESTIGE_50",
        category = "Prestige",
        name = "Prestige Veteran",
        description = "Reach Prestige 50.",
        type = "prestige",
        target = 50,
        reward = 1000,
    },
    {
        id = "PRESTIGE_100",
        category = "Prestige",
        name = "Prestige Champion",
        description = "Reach Prestige 100.",
        type = "prestige",
        target = 100,
        reward = 2000,
    },
    {
        id = "PRESTIGE_500",
        category = "Prestige",
        name = "Prestige Master",
        description = "Reach Prestige 500.",
        type = "prestige",
        target = 500,
        reward = 5000,
    },
    {
        id = "PRESTIGE_1000",
        category = "Prestige",
        name = "Prestige Legend",
        description = "Reach Prestige 1,000.",
        type = "prestige",
        target = 1000,
        reward = 10000,
    },
    {
        id = "PRESTIGE_2500",
        category = "Prestige",
        name = "Eternal",
        description = "Reach Prestige 2,500.",
        type = "prestige",
        target = 2500,
        reward = 25000,
    },
    {
        id = "PRESTIGE_5000",
        category = "Prestige",
        name = "Beyond Eternity",
        description = "Reach Prestige 5,000.",
        type = "prestige",
        target = 5000,
        reward = 50000,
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

    -- Recent GUIDs prevent duplicate kill events.
    profile.recentKillGUIDs = profile.recentKillGUIDs or {}
    profile.recentKillOrder = profile.recentKillOrder or {}

    -- Test profile support
    profile.testQuestCounter = profile.testQuestCounter or 0
end

local function InitializeDatabase()
    InitializeProfile(ForeverPrestigeDB)

    ForeverPrestigeDB.test = ForeverPrestigeDB.test or {}
    InitializeProfile(ForeverPrestigeDB.test)
end

-- =========================================================
-- PRESTIGE XP
-- =========================================================

local function GetRequiredXP(level)
    local baseLevel = math.min(level, 60)
    local extraLevels = math.max(0, level - 60)

    local baseXP = 1000 * (1.20 ^ baseLevel)
    local scaling = (1 + extraLevels / 100) ^ 2

    return math.floor(baseXP * scaling)
end

local function AddHistory(profile, amount, source)
    table.insert(profile.history, 1, {
        amount = amount,
        source = source,
        time = date("%Y-%m-%d %H:%M:%S"),
    })

    while #profile.history > 10 do
        table.remove(profile.history)
    end
end

local CheckAchievements
local RefreshPrestigeUI

local function AddXPToProfile(profile, amount, source, skipAchievements)
    amount = tonumber(amount)

    if not amount or amount <= 0 then
        return
    end

    profile.currentXP = profile.currentXP + amount
    AddHistory(profile, amount, source or "Unknown")

    local levelsGained = 0

    while profile.currentXP >= GetRequiredXP(profile.prestigeLevel + 1) do
        profile.currentXP = profile.currentXP
            - GetRequiredXP(profile.prestigeLevel + 1)

        profile.prestigeLevel = profile.prestigeLevel + 1
        levelsGained = levelsGained + 1
    end

    Print("+" .. amount .. " Prestige XP (" .. (source or "Unknown") .. ").")

    if levelsGained > 0 then
        Print("Congratulations! You reached Prestige "
            .. profile.prestigeLevel .. "!")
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

    return 0
end

CheckAchievements = function(profile)
    local unlockedSomething = true

    while unlockedSomething do
        unlockedSomething = false

        for _, achievement in ipairs(ACHIEVEMENTS) do
            local alreadyUnlocked = profile.achievements[achievement.id]

            if not alreadyUnlocked then
                local progress = GetAchievementProgress(profile, achievement)

                if progress >= achievement.target then
                    profile.achievements[achievement.id] = true
                    unlockedSomething = true

                    Print("|cff00ff00Achievement unlocked: "
                        .. achievement.name .. "!|r")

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

local function RegisterQuest(profile, questID)
    if not questID then
        return false
    end

    local questKey = tostring(questID)

    if profile.completedQuestIDs[questKey] then
        return false
    end

    profile.completedQuestIDs[questKey] = true
    profile.completedQuests = profile.completedQuests + 1

    AddXPToProfile(profile, 100, "Quest", true)
    CheckAchievements(profile)

    return true
end

-- =========================================================
-- KILL XP SYSTEM
-- =========================================================

-- Initial values only. These can be rebalanced later.
local KILL_REWARDS = {
    normal = {
        xp = 1,
        stat = "normalKills",
        label = "Normal",
    },
    elite = {
        xp = 3,
        stat = "eliteKills",
        label = "Elite",
    },
    rare = {
        xp = 10,
        stat = "rareKills",
        label = "Rare",
    },
    rareelite = {
        xp = 10,
        stat = "rareEliteKills",
        label = "Rare Elite",
    },
    worldboss = {
        xp = 10,
        stat = "worldBossKills",
        label = "World Boss",
    },
    minus = {
        xp = 1,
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

local function RegisterKill(profile, targetGUID, classification)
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
        true
    )

    CheckAchievements(profile)

    return true
end

local function HandlePartyKill(attackerGUID, targetGUID)
    -- Prestige progression is only available after character level 60.
    if UnitLevel("player") < 60 then
        return
    end

    if type(UnitTokenFromGUID) ~= "function"
        or type(UnitIsTrivial) ~= "function"
        or type(UnitClassification) ~= "function"
        or type(UnitGUID) ~= "function" then
        return
    end

    if not targetGUID or not attackerGUID then
        return
    end

    -- Resolve the killed unit immediately while the event data is current.
    local unitToken = UnitTokenFromGUID(targetGUID)

    if not unitToken then
        return
    end

    -- Unit tokens can change; confirm that the token still points to this GUID.
    if UnitGUID(unitToken) ~= targetGUID then
        return
    end

    -- Do not award XP for player kills.
    if UnitIsPlayer and UnitIsPlayer(unitToken) then
        return
    end

    -- Fail closed: only award when the API explicitly confirms
    -- that the mob is not trivial (grey / no normal XP).
    local isTrivial = UnitIsTrivial(unitToken)

    if isTrivial ~= false then
        return
    end

    local classification = UnitClassification(unitToken)

    if not classification or classification == "trivial" then
        return
    end

    RegisterKill(ForeverPrestigeDB, targetGUID, classification)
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

local function FormatNumber(number)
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

local function CreateUIButton(parent, text, width, x, y, onClick)
    -- Plain button: avoids inherited XML templates on custom client builds.
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(width, 26)
    button:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    button:SetNormalTexture("Interface\\Buttons\\UI-Panel-Button-Up")
    button:SetPushedTexture("Interface\\Buttons\\UI-Panel-Button-Down")
    button:SetHighlightTexture("Interface\\Buttons\\UI-Panel-Button-Highlight")

    local label = button:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("CENTER", button, "CENTER", 0, 0)
    label:SetText(text)
    button:SetScript("OnClick", onClick)

    return button
end

RefreshPrestigeUI = function()
    if not prestigeUI then
        return
    end

    local profile = ForeverPrestigeDB
    InitializeProfile(profile)

    local required = GetRequiredXP(profile.prestigeLevel + 1)
    local currentXP = tonumber(profile.currentXP) or 0
    local progress = math.min(currentXP / math.max(required, 1), 1)
    local unlocked = 0

    for _, achievement in ipairs(ACHIEVEMENTS) do
        if profile.achievements[achievement.id] then
            unlocked = unlocked + 1
        end
    end

    prestigeUI.levelText:SetText(FormatNumber(profile.prestigeLevel))
    prestigeUI.xpText:SetText(
        FormatNumber(currentXP) .. " / " .. FormatNumber(required) .. " XP"
    )
    prestigeUI.progressText:SetText(math.floor(progress * 100) .. "%")
    prestigeUI.xpBar:SetMinMaxValues(0, math.max(required, 1))
    prestigeUI.xpBar:SetValue(math.min(currentXP, required))

    prestigeUI.questText:SetText(
        "Quests completed: " .. FormatNumber(profile.completedQuests)
    )
    prestigeUI.killText:SetText(
        "Enemies defeated: " .. FormatNumber(profile.stats.kills or 0)
    )
    prestigeUI.achievementText:SetText(
        "Achievements: " .. unlocked .. " / " .. #ACHIEVEMENTS
    )
end

local function OpenPrestigeUI()
    if not prestigeUI then
        local frame = CreateFrame("Frame", "ForeverPrestigeMainWindow", UIParent)
        frame:SetSize(430, 310)
        frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        frame:SetFrameStrata("DIALOG")
        frame:SetClampedToScreen(true)
        frame:EnableMouse(true)
        frame:SetMovable(true)
        frame:RegisterForDrag("LeftButton")
        frame:SetScript("OnDragStart", function(self) self:StartMoving() end)
        frame:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)

        local background = frame:CreateTexture(nil, "BACKGROUND")
        background:SetTexture("Interface\\Buttons\\WHITE8X8")
        background:SetVertexColor(0.035, 0.030, 0.025, 0.97)
        background:SetAllPoints(frame)

        local borderColor = { 0.62, 0.45, 0.16, 0.95 }

        local borderTop = frame:CreateTexture(nil, "BORDER")
        borderTop:SetTexture("Interface\\Buttons\\WHITE8X8")
        borderTop:SetVertexColor(unpack(borderColor))
        borderTop:SetPoint("TOPLEFT", frame, "TOPLEFT", 1, -1)
        borderTop:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -1, -1)
        borderTop:SetHeight(2)

        local borderBottom = frame:CreateTexture(nil, "BORDER")
        borderBottom:SetTexture("Interface\\Buttons\\WHITE8X8")
        borderBottom:SetVertexColor(unpack(borderColor))
        borderBottom:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 1, 1)
        borderBottom:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -1, 1)
        borderBottom:SetHeight(2)

        local borderLeft = frame:CreateTexture(nil, "BORDER")
        borderLeft:SetTexture("Interface\\Buttons\\WHITE8X8")
        borderLeft:SetVertexColor(unpack(borderColor))
        borderLeft:SetPoint("TOPLEFT", frame, "TOPLEFT", 1, -1)
        borderLeft:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 1, 1)
        borderLeft:SetWidth(2)

        local borderRight = frame:CreateTexture(nil, "BORDER")
        borderRight:SetTexture("Interface\\Buttons\\WHITE8X8")
        borderRight:SetVertexColor(unpack(borderColor))
        borderRight:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -1, -1)
        borderRight:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -1, 1)
        borderRight:SetWidth(2)

        local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        title:SetPoint("TOP", frame, "TOP", 0, -18)
        title:SetText("FOREVER PRESTIGE")

        local subtitle = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        subtitle:SetPoint("TOP", title, "BOTTOM", 0, -5)
        subtitle:SetText("Your journey beyond level 60")

        local close = CreateFrame("Button", nil, frame)
        close:SetSize(22, 22)
        close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -7, -7)
        local closeLabel = close:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        closeLabel:SetPoint("CENTER", close, "CENTER", 0, 0)
        closeLabel:SetText("X")
        close:SetScript("OnClick", function() frame:Hide() end)

        local levelCaption = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        levelCaption:SetPoint("TOP", frame, "TOP", 0, -66)
        levelCaption:SetText("CURRENT PRESTIGE")

        local levelText = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        levelText:SetPoint("TOP", levelCaption, "BOTTOM", 0, -3)
        levelText:SetText("0")

        local xpText = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        xpText:SetPoint("TOPLEFT", frame, "TOPLEFT", 28, -128)
        xpText:SetText("0 / 0 XP")

        local progressText = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        progressText:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -28, -128)
        progressText:SetText("0%")

        local xpBar = CreateFrame("StatusBar", nil, frame)
        xpBar:SetPoint("TOPLEFT", frame, "TOPLEFT", 28, -151)
        xpBar:SetSize(374, 18)
        xpBar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
        xpBar:SetMinMaxValues(0, 1)
        xpBar:SetValue(0)

        local xpBackground = xpBar:CreateTexture(nil, "BACKGROUND")
        xpBackground:SetAllPoints(xpBar)
        if xpBackground.SetColorTexture then
            xpBackground:SetColorTexture(0.15, 0.15, 0.15, 0.9)
        else
            xpBackground:SetTexture("Interface\\Buttons\\WHITE8X8")
            xpBackground:SetVertexColor(0.15, 0.15, 0.15, 0.9)
        end

        local statsTitle = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        statsTitle:SetPoint("TOPLEFT", frame, "TOPLEFT", 28, -190)
        statsTitle:SetText("PROGRESSION")

        local questText = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        questText:SetPoint("TOPLEFT", frame, "TOPLEFT", 28, -216)
        questText:SetText("Quests completed: 0")

        local killText = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        killText:SetPoint("TOPLEFT", frame, "TOPLEFT", 28, -238)
        killText:SetText("Enemies defeated: 0")

        local achievementText = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        achievementText:SetPoint("TOPLEFT", frame, "TOPLEFT", 28, -260)
        achievementText:SetText("Achievements: 0 / 0")

        CreateUIButton(frame, "Achievements", 112, 28, -277, function()
            ShowAchievements(ForeverPrestigeDB)
        end)

        CreateUIButton(frame, "XP History", 112, 159, -277, function()
            ShowHistory(ForeverPrestigeDB)
        end)

        prestigeUI = {
            frame = frame,
            levelText = levelText,
            xpText = xpText,
            progressText = progressText,
            xpBar = xpBar,
            questText = questText,
            killText = killText,
            achievementText = achievementText,
        }
    end

    RefreshPrestigeUI()
    prestigeUI.frame:Show()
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

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("QUEST_TURNED_IN")
eventFrame:RegisterEvent("PARTY_KILL")

eventFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "QUEST_TURNED_IN" then
        if UnitLevel("player") < 60 then
            return
        end

        local questID = ...

        if not questID then
            Print("Quest event received without a quest ID.")
            return
        end

        local registered = RegisterQuest(
            ForeverPrestigeDB,
            questID
        )

        if registered then
            Print("Unique quest recorded.")
        end

    elseif event == "PARTY_KILL" then
        local attackerGUID, targetGUID = ...
        HandlePartyKill(attackerGUID, targetGUID)
    end
end)

-- =========================================================
-- INITIALIZATION
-- =========================================================

InitializeDatabase()

Print("Loaded successfully. Use /prestige for commands.")
