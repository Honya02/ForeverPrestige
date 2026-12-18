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

require(
    'eventFrame:RegisterEvent("PLAYER_TARGET_DIED")' in source
    and 'eventFrame:RegisterEvent("UNIT_FLAGS")' in source
    and 'elseif event == "PLAYER_TARGET_DIED" then' in source
    and 'elseif event == "UNIT_FLAGS" then' in source,
    "kill tracking has target-death and hostile-nameplate flag fallbacks",
)
require(
    "Addon initialized:" in source
    and 'eventFrame:IsEventRegistered("PARTY_KILL")' in source
    and "Nameplate flag kills credited:" in source,
    "kill diagnostics expose initialization and event registration state",
)

require(
    'Tooltip sharing unavailable:' in source
    and 'pcall(hooksecurefunc, GameTooltip, "SetUnit"' in source
    and 'GameTooltip:HookScript(' not in source,
    "optional tooltip integration cannot abort addon initialization through unsupported HookScript calls",
)

hud_icon_fn = source.split("local function CreatePrestigeHUD", 1)[1].split(
    "local function SetPrestigeHUDMoveMode", 1
)[0]
require(
    "level.emblem" not in hud_icon_fn
    and "INV_Misc_Gem_Diamond_01" not in hud_icon_fn,
    "Prestige level HUD no longer uses the broken white-diamond emblem",
)

zones_25 = source.split('id = "ZONES_25"', 1)[1].split("    },", 1)[0]
require(
    'icon = "Interface\\\\Icons\\\\INV_Misc_Map_01"' in zones_25,
    "Wanderer 25 uses the verified classic map texture available in the Forever client",
)

escape_fn = source.split("local function RegisterForEscape", 1)[1].split(
    "local pagesByKey", 1
)[0]
require(
    'table.insert(UISpecialFrames, frameName)' in escape_fn
    and 'RegisterForEscape("ForeverPrestigeMainWindow")' in source,
    "main Prestige window is registered with WoW ESC special-frame handling",
)

tier_fn = source.split("local PRESTIGE_HUD_TIERS", 1)[1].split(
    "local function GetPrestigeHUDTier", 1
)[0]
require(
    all("{ level = " + str(level) + "," in tier_fn for level in (0, 1, 10, 50, 100, 250, 500, 750, 1000, 1250, 1500))
    and "ApplyPrestigeHUDFrame(levelFrame, level)" in source
    and "levelFrame.ring:SetTexture(PRESTIGE_FRAME_PATH .. tostring(tier.frame or 1))" in source,
    "Prestige HUD frame artwork updates at every new rank milestone",
)

hud_fn = source.split("local function CreatePrestigeHUD", 1)[1].split(
    "local function SetPrestigeHUDMoveMode", 1
)[0]
require(
    'level.background = level:CreateTexture(nil, "BACKGROUND")' in hud_fn
    and 'level.background:SetTexture("Interface\\\\Minimap\\\\UI-Minimap-Background")' in hud_fn
    and "level.background:SetSize(PRESTIGE_DISC_SIZE, PRESTIGE_DISC_SIZE)" in hud_fn
    and 'level.ring = level:CreateTexture(nil, "ARTWORK")' in hud_fn
    and 'level.ring:SetTexture(PRESTIGE_FRAME_PATH .. "1")' in hud_fn
    and 'level.ring:SetPoint("CENTER", level, "CENTER", 0, 0)' in hud_fn
    and 'level.number:SetPoint("CENTER", level, "CENTER", 0, 0)' in hud_fn,
    "Prestige HUD draws the tier frame artwork above a black disc with the level number centered",
)

frames_ok = all((Path("Textures") / f"PrestigeFrame{n}.tga").is_file() for n in range(1, 9))
tiers_used = set(int(x) for x in __import__("re").findall(r"frame = (\d+)", tier_fn))
require(
    frames_ok and tiers_used == set(range(1, 9)),
    "all 8 Prestige frame textures exist and every one is used by a tier",
)


require(
    'bar:SetAlpha(HUDOption(settings, "prestigeBarAlpha", 1))' in source
    and 'OptionSlider(p, "Opacity", "prestigeBarAlpha"' in source,
    "XP bar opacity is both exposed in settings and applied to the live bar",
)


require(
    'settings.xpFontSize' in source and 'settings.xpAlpha' in source and 'settings.xpScale' in source
    and 'settings.xpStackSpacing' in source and 'settings.xpTravelDistance' in source,
    "floating XP settings are applied to the live notification",
)
require(
    'settings.toastDuration' in source and 'settings.toastAlpha' in source and 'settings.toastBorderSize' in source
    and 'settings.toastBgA' in source and 'settings.toastFontSize' in source,
    "achievement toast appearance and timing settings are applied",
)
require(
    'local function BuildProfilesPanel' in source and 'local function ExportUISettings' in source
    and 'local function ImportUISettings' in source and 'PROFILE_LOOKUP[key]' in source
    and 'loadstring' not in source,
    "account-wide UI profiles and safe import/export are implemented",
)
require(
    'levelFrame.ring:SetSize(frameSize, frameSize)' in source
    and 'levelFrame.background:SetSize(discSize, discSize)' in source
    and 'prestigeLevelRankFontSize' in source,
    "Prestige badge frame, disc and rank label are independently configurable",
)

print("All ForeverPrestige static regression checks passed.")

require(
    "local PRESTIGE_XP_ANCHORS" in source
    and "{ level = 11, xp = 50000 }" in source
    and "finalAnchor.xp + (level - finalAnchor.level) * 500" in source,
    "Prestige XP uses a smooth milestone curve and continues indefinitely",
)
require(
    "EnsureFuturePrestigeAchievements(profile)" in source
    and "for target = 1750, lastTarget, 250 do" in source
    and "achievement.reward) or 0) * 0.1" in source,
    "Prestige achievements continue in 250-level milestones with reduced XP rewards",
)

require(
    "local point, relativeTo, relativePoint, offsetX, offsetY = widget:GetPoint(1)" in source
    and "settings.prestigeLevelAttachX = offsetX" in source
    and "settings.prestigeLevelAttachY = offsetY" in source
    and "settings.prestigeLevelPoint = point" in source
    and "settings.prestigeBarPoint = point" in source
    and "widget:SetPoint(point, UIParent, relativePoint, offsetX, offsetY)" in source,
    "Prestige HUD move and lock persist native anchor points without screen-coordinate conversion",
)
require(
    "Keep the existing anchor (including PlayerFrame attachment) intact." in source
    and "widget:GetCenter()" not in source[source.index("local function SavePrestigeHUDPosition"):source.index("local function ReconcilePrestigeProgress")],
    "Prestige HUD move mode does not detach or reposition widgets using GetCenter",
)

move_toggle_fn = source.split("local function MoveToggleButton", 1)[1].split(
    "-- Toast mover", 1
)[0]
require(
    "local widget = Widget()" in move_toggle_fn
    and move_toggle_fn.index("local widget = Widget()") < move_toggle_fn.index("CreatePrestigeHUD()")
    and "if not widget then" in move_toggle_fn
    and move_toggle_fn.count("CreatePrestigeHUD()") == 1,
    "Move/Lock never rebuilds an existing HUD widget and overwrite its live dragged position",
)



import re

# Questing milestones use unique completed Quest IDs, while typed achievements
# rely exclusively on metadata APIs declared by the WoW Forever 1.60.1 client.
quest_defs = source.split("-- QUESTING", 1)[1].split("-- PRESTIGE", 1)[0]
quest_ids = [int(value) for value in re.findall(r'id = "QUEST_(\d+)"', quest_defs)]
quest_targets = [10, 25, 50, 100, 250, 500, 750, 1000, 1500, 2000, 3000, 3500, 4000, 5000, 6000]
require(
    sorted(quest_ids) == sorted(quest_targets),
    "Questing milestones contain one first-quest achievement and 15 unique numeric Quest ID thresholds",
)
for achievement_id in ("QUEST_FIRST",) + tuple("QUEST_" + str(value) for value in quest_targets):
    block = re.search(r'\{\s*id = "' + re.escape(achievement_id) + r'"[^}]*\}', quest_defs, re.S)
    require(
        block is not None and 'stat = "completedQuests"' in block.group(0),
        "Questing milestone " + achievement_id + " uses the unique completed-quest counter",
    )

quest_type_defs = source.split("-- Quest metadata achievements.", 1)[1].split("-- PRESTIGE", 1)[0]
quest_type_stats = {
    "NORMAL": ("questNormal", (25, 100, 250, 500)),
    "PROFESSION": ("questProfession", (1, 5, 10, 25)),
    "DUNGEON": ("questDungeon", (1, 5, 10, 25)),
    "RAID": ("questRaid", (1, 5, 10, 25)),
    "GROUP": ("questGroup", (1, 5, 10, 25)),
    "PVP": ("questPvP", (1, 5, 10, 25)),
    "HEROIC": ("questHeroic", (1, 5, 10)),
    "LEGENDARY": ("questLegendary", (1, 5)),
}
for category, (stat, targets) in quest_type_stats.items():
    for target in targets:
        achievement_id = "QUEST_" + category + "_" + str(target)
        block = re.search(r'\{\s*id = "' + re.escape(achievement_id) + r'"[^}]*\}', quest_type_defs, re.S)
        require(
            block is not None and ('stat = "' + stat + '"') in block.group(0),
            "typed Questing achievement " + achievement_id + " has a registered metadata-backed counter",
        )

repeatable_tracker = source.split("local function TrackRepeatableQuest", 1)[1].split(
    "local function SyncQuestMetadata", 1
)[0]
require(
    "C_QuestLog.IsRepeatableQuest" in repeatable_tracker
    and "profile.repeatableQuestIDs[questKey] = true" in repeatable_tracker
    and "if isNew or countTurnIn then" in repeatable_tracker,
    "repeatable quest IDs are identified by the client and repeat turn-ins are counted separately",
)
repeatable_defs = source.split("-- Repeatable quest achievements", 1)[1].split("-- PRESTIGE", 1)[0]
for achievement_id, stat in (
    ("QUEST_REPEATABLE_UNIQUE_1", "repeatableQuests"),
    ("QUEST_REPEATABLE_UNIQUE_5", "repeatableQuests"),
    ("QUEST_REPEATABLE_UNIQUE_10", "repeatableQuests"),
    ("QUEST_REPEATABLE_UNIQUE_25", "repeatableQuests"),
    ("QUEST_REPEATABLE_TURNINS_10", "repeatableQuestCompletions"),
    ("QUEST_REPEATABLE_TURNINS_25", "repeatableQuestCompletions"),
    ("QUEST_REPEATABLE_TURNINS_50", "repeatableQuestCompletions"),
    ("QUEST_REPEATABLE_TURNINS_100", "repeatableQuestCompletions"),
    ("QUEST_REPEATABLE_TURNINS_250", "repeatableQuestCompletions"),
    ("QUEST_REPEATABLE_TURNINS_500", "repeatableQuestCompletions"),
):
    block = re.search(r'\{\s*id = "' + re.escape(achievement_id) + r'"[^}]*\}', repeatable_defs, re.S)
    require(
        block is not None and ('stat = "' + stat + '"') in block.group(0),
        "repeatable Questing achievement " + achievement_id + " uses its dedicated counter",
    )

quest_classifier = source.split("local function GetQuestClassification", 1)[1].split(
    "local function ImportCompletedQuests", 1
)[0]
require(
    "C_QuestLog.GetQuestTagInfo" in quest_classifier
    and "C_QuestLog.GetQuestType" in quest_classifier
    and "Enum.QuestTag" in quest_classifier
    and "Enum.QuestTagType" in quest_classifier,
    "quest subtype tracking uses WoW Forever quest tag/type metadata APIs and enums",
)
require(
    "profile.questMetadataIDs[questKey] = stat" in quest_classifier
    and "profile.stats[stat] = (tonumber(profile.stats[stat]) or 0) + 1" in quest_classifier
    and "local function SyncQuestMetadata" in quest_classifier,
    "each unique Quest ID contributes to at most one persistent subtype counter and can be backfilled",
)
import_quests_fn = source.split("local function ImportCompletedQuests", 1)[1].split(
    "local function SyncCompletedQuests", 1
)[0]
require(
    "SyncQuestMetadata(profile)" in import_quests_fn
    and "metadataChanged" in import_quests_fn,
    "historical quest import also reconciles metadata-backed Questing achievements",
)
register_quest_fn = source.split("local function RegisterQuest", 1)[1].split(
    "-- KILL XP SYSTEM", 1
)[0]
require(
    "questID = tonumber(questID)" in register_quest_fn
    and "questID ~= math.floor(questID)" in register_quest_fn
    and "TrackQuestMetadata(profile, questID)" in register_quest_fn,
    "new quest turn-ins reject invalid IDs and immediately track verified quest metadata",
)
quest_event = source.split('elseif event == "QUEST_TURNED_IN" then', 1)[1].split(
    'elseif event == "PARTY_KILL" then', 1
)[0]
require(
    'if UnitLevel("player") < 60' not in quest_event
    and "local questXP = 0" in quest_event
    and 'if UnitLevel("player") >= 60 then' in quest_event,
    "unique quest achievements track below level 60 while Prestige XP remains level-60-only",
)


# Extensible ID data registry regression checks.
data_source = Path("ForeverPrestigeData.lua").read_text(encoding="utf-8")
require(
    "local DOMAINS = {" in data_source
    and all(('    ' + domain + ' = true,') in data_source for domain in (
        "quests", "creatures", "bosses", "items", "spells", "zones",
        "instances", "factions", "achievements", "objects", "professions",
        "mounts", "pets", "skills",
    )),
    "the extensible data registry defines all planned ID domains",
)
require(
    "function API.RecordID(domain, value, metadata)" in data_source
    and "function API.HasID(domain, value)" in data_source
    and "function API.GetCount(domain)" in data_source
    and "already recorded" in data_source
    and "invalid ID" in data_source,
    "the data registry validates IDs, deduplicates progress and exposes a stable public API",
)
require(
    '"QUEST_TURNED_IN"' in data_source
    and '"PARTY_KILL"' in data_source
    and '"UNIT_DIED"' in data_source
    and '"ENCOUNTER_END"' in data_source
    and '"CHAT_MSG_LOOT"' in data_source,
    "quest, creature, boss and looted-item IDs are captured from live game events",
)
require(
    'ForeverPrestigeData.lua' in Path("ForeverPrestige_Forever.toc").read_text(encoding="utf-8"),
    "the ID data layer is loaded by the WoW Forever addon package",
)


require(
    "function API.AttachAchievements(achievementList)" in data_source
    and "dataUniqueItems" in data_source
    and "dataUniqueCreatures" in data_source
    and "dataUniqueBosses" in data_source
    and "pcall(CheckAchievements, ForeverPrestigeDB)" in data_source
    and "ForeverPrestigeData.AttachAchievements(ACHIEVEMENTS)" in source,
    "ID-backed collection milestones are attached to the existing achievement engine without changing its UI",
)


require(
    "cp ForeverPrestige.lua ForeverPrestigeData.lua ForeverPrestige_Forever.toc dist/ForeverPrestige/" in Path(".github/workflows/release.yml").read_text(encoding="utf-8"),
    "release packaging includes the ID tracking module required by the TOC",
)


require(
    "## OptionalDeps: NorgannonDB" in Path("ForeverPrestige_Forever.toc").read_text(encoding="utf-8")
    and "NorgannonDB.RequireSchema" in data_source
    and "NorgannonDB.Get" in data_source
    and "function API.IsDatabaseAvailable()" in data_source
    and "function API.GetDatabaseRecord(domain, id)" in data_source,
    "NorgannonDB schema-compatible metadata enrichment is optional and never blocks addon startup",
)


api_init = data_source.split("function API.IsDatabaseAvailable()", 1)[0]
require(
    api_init.index("ForeverPrestigeData = ForeverPrestigeData or {}") < api_init.index("function API.IsDatabaseAvailable()")
    and "local validID = tonumber(id)" in data_source,
    "the data module initializes its public API before defining methods and validates database lookups",
)
