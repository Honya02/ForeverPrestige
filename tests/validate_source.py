#!/usr/bin/env python3
"""Static regression checks for ForeverPrestige client/API integration."""
from pathlib import Path

source = Path("ForeverPrestige.lua").read_text(encoding="utf-8")

def require(condition, message):
    if not condition:
        raise SystemExit("FAIL: " + message)
    print("PASS: " + message)

require(
    "pcall(GetAchievementInfo, achievementID)" in source
    and "GetAchievementInfo, categoryID, index" not in source,
    "native achievement metadata is queried by achievement ID, not unsupported category/index overload",
)

achievement_fn = source.split("local function AddNativeAchievementByID", 1)[1].split(
    "local function ImportNativeLegacyAchievements", 1
)[0]
require(
    "wasEarnedByMe" in achievement_fn
    and "local infoOK, nativeID, achievementName, points, completed" in achievement_fn
    and "meta.icon = icon" in achievement_fn,
    "native achievement return values are mapped using the documented ID overload",
)

require(
    'eventFrame:RegisterEvent("QUEST_COMPLETE")' in source
    and 'elseif event == "QUEST_COMPLETE" then' in source
    and "CaptureQuestRewardXP()" in source,
    "quest base XP is captured before turn-in while the reward dialog is available",
)

quest_capture = source.split("local function CaptureQuestRewardXP", 1)[1].split(
    "local function GetQuestPrestigeXP", 1
)[0]
require(
    "pcall(GetQuestLogRewardXP, questID)" in quest_capture
    and "baseXP > 0 and baseXP or totalXP" in quest_capture,
    "quest XP prefers the unmodified baseXP return value",
)

kill_fn = source.split("local function GetKillClassification", 1)[1].split(
    "local function AreGroupMembersDead", 1
)[0]
kill_code = "\\n".join(line.split("--", 1)[0] for line in kill_fn.splitlines())
require(
    kill_code.index("if unitToken and type(UnitIsBossMob)") < kill_code.index("if unitToken and type(UnitClassification)")
    and "KNOWN_BOSS_NAMES[normalizedName]" in kill_code,
    "boss flags and known boss names are checked before elite classification",
)

world_entry = source.split("local function HandleWorldEntry", 1)[1].split(
    "eventFrame:RegisterEvent", 1
)[0]
require(
    "CreatePrestigeHUD()" in world_entry
    and "SyncCompletedQuests()" in world_entry
    and "OpenPrestigeUI()" not in world_entry,
    "world-entry refresh no longer reopens a window the player closed",
)

print("All ForeverPrestige static regression checks passed.")
