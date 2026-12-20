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

tooltip_hook = source.split("local function InstallPrestigeTooltipSharing", 1)[1].split(
    "local eventFrame = CreateFrame", 1
)[0]
tooltip_add = source.split("local function FindPrestigeTooltipLine", 1)[1].split(
    "local function RefreshPrestigeTooltipForSender", 1
)[0]
require(
    'pcall(hooksecurefunc, GameTooltip, "SetUnit", CaptureTooltipUnit)' in tooltip_hook
    and "CaptureTooltipUnit" in tooltip_hook
    and 'pcall(hook, GameTooltip, "OnUpdate"' not in tooltip_hook
    and "EnsureCurrentUnitTooltip" not in tooltip_hook
    and "elapsed < 0.12" not in tooltip_hook
    and 'pcall(AddPrestigeLevelToTooltip, tooltip, unit)' in tooltip_hook
    and "MakeTooltipClickThrough(GameTooltip)" in tooltip_hook
    and 'GameTooltip.HookScript, GameTooltip, "OnShow", MakeTooltipClickThrough' in tooltip_hook
    and "MakeTooltipClickThrough(tooltip)" in tooltip_hook
    and "tooltip.__foreverPrestigeMouseWasEnabled" not in tooltip_hook
    and 'pcall(tooltip.EnableMouse, tooltip, false)' in tooltip_hook
    and 'lineText:find("Prestige Level:", 1, true)' in tooltip_add
    and "waiting for addon data" in tooltip_add,
    "Prestige tooltip is added once after SetUnit, uses no OnUpdate polling, and lets clicks pass through",
)
tooltip_refresh = source.split("local function RefreshPrestigeTooltipForSender", 1)[1].split(
    "local function InstallPrestigeTooltipSharing", 1
)[0]
require(
    "GameTooltip.__foreverPrestigeCurrentUnit = unit" in tooltip_refresh
    and "pcall(AddPrestigeLevelToTooltip, GameTooltip, unit, key)" in tooltip_refresh
    and "GameTooltip.SetUnit" not in tooltip_refresh,
    "a received peer Prestige Level replaces the pending tooltip line without rebuilding the tooltip",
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
    and "ApplyPrestigeHUDFrame(levelFrame, level, settings)" in source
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
    and 'level.number:SetPoint("CENTER", level.background, "CENTER", 0, 0)' in hud_fn,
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

toast_fn = source.split("local function ShowAchievementCelebration", 1)[1].split(
    "local function ShowPrestigeLevelUp", 1
)[0]
require(
    "achievement.description" in toast_fn
    and "SetWordWrap(true)" in toast_fn
    and "rewardXP" in toast_fn
    and '" Prestige XP"' in toast_fn,
    "achievement toast displays the achievement description and its Prestige XP reward",
)
require(
    "ShowAchievementCelebration(achievement, achievementXP)" in source
    and "ShowAchievementCelebration(previewAchievement, previewReward)" in source,
    "live unlocks and toast previews pass the exact calculated Prestige XP reward",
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
move_mode_fn = source.split("local function SetPrestigeHUDMoveMode", 1)[1].split(
    "local function SavePrestigeHUDPosition", 1
)[0]
require(
    'widget:SetFrameStrata("HIGH")' in move_mode_fn
    and 'widget:SetFrameStrata("FULLSCREEN_DIALOG")' not in move_mode_fn
    and "widget:SetFrameLevel(100)" not in move_mode_fn,
    "Movable HUD stays below the settings dialog so its Lock button remains clickable",
)
color_picker_fn = source.split("local function OpenColorPicker", 1)[1].split(
    "local function Swatch", 1
)[0]
require(
    "picker.func = Apply" in color_picker_fn
    and "picker.opacityFunc = Apply" in color_picker_fn
    and "picker.cancelFunc = Cancel" in color_picker_fn
    and "pcall(picker.Show, picker)" in color_picker_fn
    and "pcall(picker.Hide, picker)" in color_picker_fn
    and "picker:SetupColorPickerAndShow" not in color_picker_fn,
    "WoW Forever color picker uses working legacy apply and explicit cancel callbacks",
)



import re

# Questing milestones use unique completed Quest IDs, while typed achievements
# rely exclusively on metadata APIs declared by the WoW Forever 1.60.1 client.
quest_defs = source.split("-- QUESTING", 1)[1].split("-- PRESTIGE", 1)[0]
quest_ids = [int(value) for value in re.findall(r'id = "QUEST_(\d+)"', quest_defs)]
quest_targets = [100, 250, 500, 1000, 2000, 3500, 5000, 6000]
require(
    sorted(quest_ids) == sorted(quest_targets),
    "Questing milestones keep one clean main progression without the duplicate intermediate set",
)
for achievement_id in ("QUEST_FIRST",) + tuple("QUEST_" + str(value) for value in quest_targets):
    block = re.search(r'\{\s*id = "' + re.escape(achievement_id) + r'"[^}]*\}', quest_defs, re.S)
    require(
        block is not None and 'stat = "completedQuests"' in block.group(0),
        "Questing milestone " + achievement_id + " uses the unique completed-quest counter",
    )

quest_type_defs = source.split("-- A small set of genuinely distinct quest types.", 1)[1].split("-- PRESTIGE", 1)[0]
quest_type_stats = {
    "PROFESSION": ("questProfession", (10,)),
    "DUNGEON": ("questDungeon", (10,)),
    "RAID": ("questRaid", (5,)),
    "GROUP": ("questGroup", (10,)),
    "PVP": ("questPvP", (10,)),
    "HEROIC": ("questHeroic", (5,)),
    "LEGENDARY": ("questLegendary", (1,)),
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
        "mounts", "pets", "skills", "recipes", "seenCreatures",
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
    and "transmogHead" in data_source
    and "transmogTotal" in data_source
    and "function API.RefreshTransmogCollection()" in data_source
    and 'elseif event == "TRANSMOG_COLLECTION_UPDATED" then' in data_source
    and "pcall(CheckAchievements, ForeverPrestigeDB)" in data_source
    and "ForeverPrestigeData.AttachAchievements(ACHIEVEMENTS)" in source,
    "native appearance collection counts refresh and feed the existing achievement engine",
)


require(
    "cp ForeverPrestige.lua ForeverPrestigeData.lua ForeverPrestige_Forever.toc THIRD_PARTY_NOTICES.md icon.tga icon.png" in Path(".github/workflows/release.yml").read_text(encoding="utf-8")
    and "AchievmentSound1.ogg dist/ForeverPrestige/" in Path(".github/workflows/release.yml").read_text(encoding="utf-8"),
    "release packaging includes the ID tracking module and bundled achievement sound",
)


addon_toc = Path("ForeverPrestige_Forever.toc").read_text(encoding="utf-8")
release_workflow = Path(".github/workflows/release.yml").read_text(encoding="utf-8")
require(
    "## Dependencies: NorgannonDB" in addon_toc
    and "NorgannonDB.RequireSchema" in data_source
    and "NorgannonDB.Get" in data_source
    and "function API.IsDatabaseAvailable()" in data_source
    and "function API.GetDatabaseRecord(domain, id)" in data_source,
    "ForeverPrestige declares NorgannonDB as a required, load-before dependency",
)
require(
    'NORGANNONDB_COMMIT="d3d144a8b2d32ae7fb6a0390141f35b3aa55d216"' in release_workflow
    and "codeload.github.com/zmarotrix/NorgannonDB/tar.gz/$NORGANNONDB_COMMIT" in release_workflow
    and "NorgannonDB-src/LICENSE" in release_workflow
    and "NorgannonDB-src/NOTICE.md" in release_workflow
    and "dist/NorgannonDB/" in release_workflow
    and 'zip -r "../$ZIP" ForeverPrestige NorgannonDB' in release_workflow
    and "NorgannonDB.toc" in release_workflow,
    "release packaging bundles a pinned NorgannonDB source copy with its GPL and upstream notices",
)


require(
    data_source.index("ForeverPrestigeData = ForeverPrestigeData or {}") < data_source.index("function API.IsDatabaseAvailable()")
    and "local validID = tonumber(id)" in data_source,
    "the data module initializes its public API before defining methods and validates database lookups",
)


# Full achievement-definition and tracker coverage audit.
achievement_section = source.split("local ACHIEVEMENTS = {", 1)[1].split(
    "\n}\n\n-- Every achievement receives", 1
)[0]
achievement_blocks = re.findall(
    r'\{\s*id\s*=\s*"([^"]+)"([\s\S]*?)\n\s*\},',
    achievement_section,
)
achievement_ids = [match[0] for match in achievement_blocks]
require(
    len(achievement_blocks) >= 70
    and len(achievement_ids) == len(set(achievement_ids)),
    "all static achievement definitions have unique IDs",
)

allowed_types = {"stat", "prestige", "accountStat", "accountFlag"}
achievement_stats = set()
for achievement_id, body in achievement_blocks:
    type_match = re.search(r'type\s*=\s*"([^"]+)"', body)
    target_match = re.search(r'target\s*=\s*(\d+)', body)
    icon_match = re.search(r'icon\s*=\s*"([^"]+)"', body)
    require(
        type_match is not None and type_match.group(1) in allowed_types,
        "achievement " + achievement_id + " uses a supported progress type",
    )
    require(
        target_match is not None and int(target_match.group(1)) > 0,
        "achievement " + achievement_id + " has a positive numeric target",
    )
    require(
        icon_match is not None and icon_match.group(1).startswith(r"Interface\\Icons\\"),
        "achievement " + achievement_id + " has an assigned WoW icon path",
    )
    stat_match = re.search(r'stat\s*=\s*"([^"]+)"', body)
    if type_match and type_match.group(1) == "stat":
        require(stat_match is not None, "stat achievement " + achievement_id + " declares its counter")
        if stat_match:
            achievement_stats.add(stat_match.group(1))

progress_fn = source.split("local function GetAchievementProgress", 1)[1].split(
    "local PRESTIGE_ACHIEVEMENT_IDS", 1
)[0]
require(
    all(('achievement.type == "' + kind + '"') in progress_fn
        for kind in ("stat", "prestige", "accountStat", "accountFlag")),
    "the progress resolver handles every achievement type used by the definitions",
)

tracker_routes = {
    "completedQuests": ("RegisterQuest(profile", "profile.completedQuests"),
    "questNormal": ("TrackQuestMetadata(profile, questID)", "profile.stats[stat]"),
    "questProfession": ("TrackQuestMetadata(profile, questID)", "profile.stats[stat]"),
    "questDungeon": ("TrackQuestMetadata(profile, questID)", "profile.stats[stat]"),
    "questRaid": ("TrackQuestMetadata(profile, questID)", "profile.stats[stat]"),
    "questGroup": ("TrackQuestMetadata(profile, questID)", "profile.stats[stat]"),
    "questPvP": ("TrackQuestMetadata(profile, questID)", "profile.stats[stat]"),
    "questHeroic": ("TrackQuestMetadata(profile, questID)", "profile.stats[stat]"),
    "questLegendary": ("TrackQuestMetadata(profile, questID)", "profile.stats[stat]"),
    "repeatableQuests": ("TrackRepeatableQuest(profile, questID", "profile.stats.repeatableQuests"),
    "repeatableQuestCompletions": ("TrackRepeatableQuest(profile, questID", "profile.stats.repeatableQuestCompletions"),
    "kills": ("RegisterKill(profile", "profile.stats.kills = profile.stats.kills + 1"),
    "normalKills": ("KILL_REWARDS", "normalKills"),
    "eliteKills": ("KILL_REWARDS", "eliteKills"),
    "rareKills": ("KILL_REWARDS", "rareKills"),
    "rareEliteKills": ("KILL_REWARDS", "rareEliteKills"),
    "worldBossKills": ("KILL_REWARDS", "worldBossKills"),
    "visitedZones": ("RegisterVisitedZone()", "profile.visitedZoneIDs"),
}
for stat in sorted(achievement_stats):
    if stat in tracker_routes:
        tokens = tracker_routes[stat]
        require(
            all(token in source for token in tokens),
            "achievement counter " + stat + " has a registered gameplay tracking route",
        )
    elif stat == "legacyAchievements":
        require(
            "ImportNativeLegacyAchievements" in source
            and "ForeverPrestigeAccountDB.legacyAchievements = total" in source,
            "achievement counter legacyAchievements is imported from native achievements",
        )
    elif stat == "legacyDungeonCriteriaCount":
        require(
            "LEGACY_DUNGEON_CRITERIA_LOOKUP" in source
            and "ForeverPrestigeAccountDB.legacyDungeonCriteriaCount = dungeonCriteriaCount" in source,
            "achievement counter legacyDungeonCriteriaCount is imported from native dungeon criteria",
        )
    else:
        require(False, "achievement counter " + stat + " has an explicit tracker route")

require(
    'icon = icon:gsub("\\\\+", "\\\\")' in source
    and "ACHIEVEMENT_ICON_FALLBACKS[achievement.category]" in source
    and "local function EnsureAchievementIcons()" in source
    and "Interface\\\\Icons\\\\Achievement_" not in achievement_section
    and 'icon = "Interface\\\\Icons\\\\INV_Misc_Gem_Diamond_01"' in source,
    "static and generated achievements use supported WoW icon textures with safe category fallbacks",
)
require(
    "profile.recentAchievements = profile.recentAchievements or {}" in source
    and "local function RecordRecentAchievement" in source
    and "while #profile.recentAchievements > 20 do" in source
    and "RecordRecentAchievement(profile, achievement)" in source,
    "recent achievement unlocks are persisted, de-duplicated and bounded",
)
overview_fn = source.split("local function BuildOverviewPage", 1)[1].split(
    "local function BuildAchievementsPage", 1
)[0]
require(
    'recentTitle:SetText("RECENT ACHIEVEMENTS")' in overview_fn
    and "for index = 1, 5 do" in overview_fn
    and "profile.recentAchievements or {}" in overview_fn
    and "row.icon:SetTexture(icon)" in overview_fn,
    "Overview displays the five most recent unlocked achievements with their icons",
)


require(
    "local function BackfillRecentAchievementHistory(profile)" in source
    and 'historyEntry.source:match("^Achievement:%s*(.+)$")' in source
    and "BackfillRecentAchievementHistory(profile)" in overview_fn,
    "Overview migrates recent achievement timestamps from the existing XP history when available",
)
require(
    'Collection = "Interface\\\\Icons\\\\INV_Misc_Book_09"' in source
    and "ACHIEVEMENT_ICON_FALLBACKS[achievement.category]" in source,
    "dynamically attached Collection achievements receive a safe category icon",
)

data_source = Path("ForeverPrestigeData.lua").read_text(encoding="utf-8")
require(
    "local TRANSMOG_SLOT_ORDER = {" in data_source
    and "category = 1" in data_source
    and "category = 2" in data_source
    and "category = 4" in data_source
    and "category = 7" in data_source
    and "category = 8" in data_source
    and "category = 9" in data_source
    and "category = 10" in data_source
    and "category = 11" in data_source
    and "category = 3" in data_source
    and "category = 12" in data_source
    and "category = 13" in data_source
    and "category = 14" in data_source
    and "category = 15" in data_source
    and "category = 16" in data_source
    and "category = 17" in data_source
    and "category = 18" in data_source
    and "category = 19" in data_source
    and "category = 20" in data_source
    and "category = 21" in data_source
    and "category = 22" in data_source
    and "category = 23" in data_source
    and "category = 24" in data_source
    and "category = 25" in data_source
    and "category = 26" in data_source
    and "category = 27" in data_source
    and "category = 28" in data_source
    and "category = 29" in data_source
    and "collection.GetCategoryTotal" in data_source
    and "collection.GetCategoryCollectedCount" in data_source
    and "local function ReadNativeTransmogCollection()" in data_source
    and "local function BuildTransmogMilestones(maximum)" in data_source
    and "function API.AttachAchievements(achievementList)" in data_source
    and "function API.RefreshTransmogCollection()" in data_source
    and "TRANSMOG_COLLECTION_UPDATED" in data_source
    and "TRANSMOG_APPEARANCE_" in data_source
    and "C_Item.GetItemInfoInstant" not in data_source
    and "BuildTransmogCatalog" not in data_source
    and "TrackTransmogItem" not in data_source
    and "BackfillTransmogCollection" not in data_source
    and "transmogTotal" in data_source,
    "Collection achievements use native WoW Forever appearance counts and refresh on collection updates",
)

def proportional_targets(maximum):
    percentages = (0.08, 0.15, 0.27, 0.46, 0.61, 0.76, 1.0)
    targets = []
    previous = 0
    for percentage in percentages:
        target = max(1, min(maximum, int(maximum * percentage + 0.5)))
        if target > previous:
            targets.append(target)
            previous = target
    if previous < maximum:
        targets.append(maximum)
    return targets

require(
    proportional_targets(131) == [10, 20, 35, 60, 80, 100, 131],
    "proportional milestones reproduce the 131-item example and end at the exact maximum",
)


# Spell ID recovery: enumerate the existing spellbook as well as future casts.
require(
    "local function SpellIDFromBookSlot(slot)" in data_source
    and 'GetSpellBookItemInfo, slot, BOOKTYPE_SPELL or "spell"' in data_source
    and 'link:match("|Hspell:(%d+)")' in data_source,
    "known spell IDs are recovered from spellbook item metadata and spell hyperlinks",
)
require(
    "local function RecordKnownSpells()" in data_source
    and "GetNumSpellTabs" in data_source
    and "GetSpellTabInfo" in data_source
    and "GetNumSpellBookItems" in data_source
    and 'API.RecordID("spells", spellID)' in data_source,
    "spellbook backfill scans every spell tab with a flat-book fallback and deduplicates IDs",
)
require(
    '"SPELLS_CHANGED"' in data_source
    and "RecordKnownSpells()" in data_source
    and 'C_Timer.After(1, function()' in data_source
    and 'if event == "PLAYER_ENTERING_WORLD" then\n            RecordKnownSpells()' in data_source,
    "spellbook IDs are imported at startup, on world entry and whenever the spellbook changes",
)
require(
    "local ok, _, _, _, _, _, _, resolvedID = pcall(GetSpellInfo, spell)" in data_source
    and "spellID = ValidID(spellID)" in data_source,
    "cast tracking resolves spell names through the correct GetSpellInfo spellID return",
)

# Bank item discovery: scan bank contents only while the bank is open.
bank_tracker = data_source.split("local function RecordBankInventory()", 1)[1].split(
    "local function RecordCurrentZone()", 1
)[0]
require(
    "local bankOpen = false" in data_source
    and "scanBankBag(-1)" in bank_tracker
    and "NUM_BANKBAGSLOTS" in bank_tracker
    and "GetContainerNumSlots" in bank_tracker
    and "GetContainerItemID" in bank_tracker
    and 'API.RecordID("items", itemID)' in bank_tracker,
    "bank inventory backfill records unique item IDs from the main bank and purchased bank bags",
)
require(
    '"BANKFRAME_OPENED"' in data_source
    and '"BANKFRAME_CLOSED"' in data_source
    and '"PLAYERBANKSLOTS_CHANGED"' in data_source
    and 'elseif event == "BANKFRAME_OPENED" then' in data_source
    and 'elseif event == "BANKFRAME_CLOSED" then' in data_source
    and 'if bankOpen then RecordBankInventory() end' in data_source,
    "bank scanning starts on bank open, refreshes after bank slot changes and stops on close",
)

# Expanded collection backfills: mounts, battle/vanity pets, skills, professions,
# known recipes, factions and encountered NPCs are tracked independently.
require(
    "local function RecordKnownMounts()" in data_source
    and "C_MountJournal" in data_source
    and "journal.GetMountIDs" in data_source
    and "journal.GetMountInfoByID" in data_source
    and 'API.RecordID("mounts", mountID' in data_source,
    "owned mounts are backfilled from the native mount journal by mount ID",
)
require(
    "local function RecordKnownPets()" in data_source
    and 'GetNumCompanions, "CRITTER"' in data_source
    and "C_PetJournal.GetOwnedPetIDs" in data_source
    and "C_PetJournal.GetPetInfoTableByPetID" in data_source
    and 'API.RecordID("pets", speciesID' in data_source,
    "vanity companions and owned battle-pet species are backfilled without counting unowned journal entries",
)
require(
    "local function RecordKnownSkillsAndProfessions()" in data_source
    and "C_SkillInfo.GetNumSkillLines" in data_source
    and "C_SkillInfo.GetSkillLineInfo" in data_source
    and 'API.RecordID("skills", skillID, metadata)' in data_source
    and 'API.RecordID("professions", skillID' in data_source,
    "known skill lines and recognized profession skills are imported from the structured skill API",
)
require(
    "local function RecordKnownProfessionRecipes()" in data_source
    and "local catalog = BuildRecipeCatalog()" in data_source
    and "IsRecipeSpellKnown(recipeID, tradeskill)" in data_source
    and "tradeskill.GetAllProfessionTradeSkillLines" in data_source
    and "tradeskill.GetProfessionInfoBySkillLineID" in data_source
    and 'API.RecordID("recipes", recipeID' in data_source,
    "known profession recipes are backfilled from spellbook history and current known recipe spells",
)
require(
    "function API.RefreshCollectionAchievements()" in data_source
    and "journal.GetMountIDs" in data_source
    and "journal.GetMountInfoByID" in data_source
    and "C_PetJournal.GetOwnedPetIDs" in data_source
    and "C_PetJournal.GetPetInfoTableByPetID" in data_source
    and "journal.GetPetInfoTableBySpeciesID" in data_source
    and 'GetNumCompanions, "CRITTER"' in data_source
    and "PET_JOURNAL_PET_DELETED" in data_source
    and "IsPlayerSpell" in data_source
    and "IsSpellKnown" in data_source
    and "store.ids.spells" in data_source
    and "knownRecipeIDs[recipeID] = true" in data_source
    and "catalog.byID[recipeID] = skillLineID or 0" in data_source
    and "C_Reputation.GetFactionDataByIndex" in data_source
    and "highestReaction" in data_source
    and "historical" in data_source
    and "COLLECTION_REPUTATION_" in data_source
    and "COLLECTION_TOTAL_" in data_source
    and "GetAllRecipeIDs" not in data_source
    and "GetPetInfoByPetID" not in data_source,
    "mounts, battle pets, recipes, professions, reputation tiers and overall collection use documented Forever APIs",
)

require(
    "local function RecordKnownFactions()" in data_source
    and "C_Reputation.GetNumFactions" in data_source
    and "C_Reputation.GetFactionDataByIndex" in data_source
    and 'API.RecordID("factions", factionID' in data_source
    and "highestReaction" in data_source,
    "known faction IDs and current reputation metadata are backfilled from the reputation API",
)
require(
    "local function RecordSeenCreatureGUID(guid, unit)" in data_source
    and 'API.RecordID("seenCreatures", id, metadata)' in data_source
    and '"PLAYER_TARGET_CHANGED"' in data_source
    and '"UPDATE_MOUSEOVER_UNIT"' in data_source
    and '"NAME_PLATE_UNIT_ADDED"' in data_source,
    "encountered NPC IDs are tracked separately from confirmed kill IDs",
)
require(
    '"NEW_MOUNT_ADDED"' in data_source
    and '"NEW_PET_ADDED"' in data_source
    and '"PET_JOURNAL_LIST_UPDATE"' in data_source
    and '"SKILL_LINES_CHANGED"' in data_source
    and '"TRADE_SKILL_LIST_UPDATE"' in data_source
    and '"FACTION_STANDING_CHANGED"' in data_source
    and '"UPDATE_FACTION"' in data_source,
    "collection, skill, profession and faction changes trigger incremental backfills",
)
require(
    "recipes = \"recipes\"" in data_source
    and 'professions = "recipes"' not in data_source
    and "dataUniqueSeenCreatures" in data_source
    and "dataUniqueMounts" in data_source
    and "dataUniquePets" in data_source
    and "dataUniqueFactions" in data_source
    and "dataUniqueProfessions" in data_source
    and "dataUniqueRecipes" in data_source
    and "dataUniqueSkills" in data_source,
    "new ID domains maintain separate statistics and recipe metadata is not confused with profession IDs",
)


# Collection is a three-level tree: Collection > section > detail.
require(
    "Collection =" in source
    and 'local MAIN_ORDER = { "Questing", "Combat", "Exploration", "Dungeons & Raids", "Prestige", "Legacy", "Collection" }' in source
    and 'Collection = { "Transmog", "Tradecrafts", "Mounts", "Pets", "Reputation", "Overall" }' in source
    and "local TRANSMOG_SUBCATEGORIES = {" in source
    and 'if a.transmogSlot or a.transmogOverall then return "Transmog" end' in source
    and 'if a.transmogSlot then return TRANSMOG_SUBCATEGORIES[a.transmogSlot] end' in source
    and 'if a.transmogOverall then return "Overall" end' in source
    and "local function ThirdCategoryOf(a, subKey)" in source
    and "collectionSubgroup" in source
    and "Armor" in source
    and "Weapons" in source
    and "Tradecrafts" in source
    and "Pets" in source
    and "Reputation" in source,
    "Collection groups transmog and tradecrafts into nested three-level categories",
)
tree_fn = source.split("local function BuildAchievementsPage", 1)[1].split(
    "local function BuildHistoryPage", 1
)[0]
require(
    'local selMain, selSub, selThird = "ALL", nil, nil' in tree_fn
    and "children = {}, childList = {}" in tree_fn
    and "local childInfo = selThird and subInfo.children[selThird]" in tree_fn
    and "for _, child in ipairs(sub.childList) do" in tree_fn
    and "28, 22, selThird == child.key" in tree_fn,
    "achievement tree renders and filters a third nested level without changing row styling",
)
require(
    "collectionSubgroup = subgroup" in data_source
    and '"Tradecrafts", false, professionName' in data_source,
    "profession recipe achievements are nested under their matching Tradecrafts profession",
)


# Zone quest titles are unique to Classic zones; only the two continents
# retain the Loremaster naming convention. Expansion continents are excluded.
require(
    'local CLASSIC_QUEST_CONTINENTS = {' in source
    and '["Eastern Kingdoms"] = true' in source
    and '["Kalimdor"] = true' in source
    and 'local function IsClassicQuestContinent(continentName)' in source
    and 'if IsClassicQuestContinent(continentName) then' in source
    and 'name = "Loremaster of " .. continent.name' in source
    and 'name = GetQuestLocationAchievementName(location.name)' in source
    and '["Stranglethorn Vale"] = "Secrets Beneath the Canopy"' in source
    and '["Duskwood"] = "Shadows Over Duskwood"' in source
    and '["Tanaris"] = "The Sands of Time"' in source
    and '["Felwood"] = "Whispers of the Ancient Forest"' in source
    and '["Winterspring"] = "The Frozen Frontier"' in source
    and '"Loremaster: " .. location.name' not in source
    and '"Loremaster of Forever"' not in source
    and 'name = "Explorer: " .. location.name' not in source
    and 'name = "Explore: " .. location.name' not in source,
    "zone quest achievements use distinct Classic-themed titles and only Eastern Kingdoms/Kalimdor use Loremaster",
)

require(
    "local QUEST_LOCATION_BY_ID = {}" in source
    and "local function BuildQuestLocationCatalog(profile)" in source
    and "NorgannonDB" in source
    and "db.quests" in source
    and "zoneOrSort" in source
    and "QUEST_CONTINENT_" in source
    and "QUEST_LOCATION_" in source,
    "zone and continent completion achievements are generated from the optional WoW Forever quest database",
)
require(
    "SyncQuestLocations(profile)" in source
    and "profile.questLocationQuestIDs[questKey]" in source
    and "TrackQuestLocation(profile, questID)" in source
    and "local locationChanged = SyncQuestLocations(profile)" in source,
    "historical unique quest IDs are backfilled into zone and continent completion without duplicate credit",
)


# Logo assets must be included in the shipped addon, not only in the source repository.
workflow = Path(".github/workflows/release.yml").read_text(encoding="utf-8")
toc = Path("ForeverPrestige_Forever.toc").read_text(encoding="utf-8")
require(
    Path("icon.tga").is_file()
    and Path("icon.png").is_file()
    and '## IconTexture: Interface\\AddOns\\ForeverPrestige\\icon.tga' in toc
    and "THIRD_PARTY_NOTICES.md icon.tga icon.png AchievmentSound1.ogg dist/ForeverPrestige/" in workflow
    and "test -s dist/ForeverPrestige/AchievmentSound1.ogg" in workflow,
    "logo assets are declared in the TOC and included in the packaged addon folder",
)


# Validate the actual TGA RLE stream, not just its header or file size.
icon_data = Path("icon.tga").read_bytes()
icon_header = icon_data[:18]


def valid_tga_rle(data):
    if len(data) < 18 or data[2] != 10 or data[16] != 24:
        return False
    width = int.from_bytes(data[12:14], "little")
    height = int.from_bytes(data[14:16], "little")
    if width != 128 or height != 128:
        return False
    offset = 18
    pixels = 0
    total = width * height
    while pixels < total:
        if offset >= len(data):
            return False
        packet = data[offset]
        offset += 1
        count = (packet & 0x7F) + 1
        if pixels + count > total:
            return False
        offset += 3 if packet & 0x80 else count * 3
        if offset > len(data):
            return False
        pixels += count
    return pixels == total


require(
    'logo:SetPoint("TOPLEFT", frame, "TOPLEFT", 13, -11)' in source
    and valid_tga_rle(icon_data),
    "addon logo uses a visible header anchor and a complete 128x128 24-bit TGA RLE image",
)


data_source = Path("ForeverPrestigeData.lua").read_text(encoding="utf-8")
creature_guid_fn = data_source.split("local function CreatureIDFromGUID", 1)[1].split(
    "local function ItemIDFromLink", 1
)[0]
require(
    "IsSecretValue(guid)" in creature_guid_fn
    and 'guid:match("^Creature%-.-%-(%d+)%-")' in creature_guid_fn,
    "creature GUID parsing rejects secret values before string matching",
)
seen_guid_fn = data_source.split("local function RecordSeenCreatureGUID", 1)[1].split(
    "local function RecordSeenCreature(unit)", 1
)[0]
require(
    "IsSecretValue(name)" in seen_guid_fn
    and "IsSecretValue(level)" in seen_guid_fn
    and "IsSecretValue(classification)" in seen_guid_fn,
    "creature metadata ignores restricted unit name, level and classification values",
)
tooltip_key_fn = source.split("local function NormalizePlayerKey", 1)[1].split(
    "local function PlayerKeysMatch", 1
)[0]
require(
    "IsSecretValue(name)" in tooltip_key_fn
    and "IsSecretValue(realm)" in tooltip_key_fn
    and "pcall(UnitName, unit)" in tooltip_key_fn,
    "player tooltip identity checks secret unit names and realms before string operations",
)
require(
    "(tonumber(profile.testQuestCounter) or 0) + 1" in source,
    "test quest counter safely initializes missing saved data",
)
require(
    "profile.achievements = type(profile.achievements) == \"table\"" in source,
    "achievement checking tolerates profiles without initialized achievement tables",
)


profile_init = source.split("local function InitializeProfile", 1)[1].split(
    "local function InitializeDatabase", 1
)[0]
require(
    'type(profile.achievements) == "table"' in profile_init
    and 'type(profile.stats) == "table"' in profile_init
    and 'type(profile.settings) == "table"' in profile_init
    and 'type(profile.history) == "table"' in profile_init,
    "profile migration repairs missing or malformed nested SavedVariables tables",
)
require(
    "type(ForeverPrestigeAccountDB.achievementClaims) == \"table\"" in source
    and "type(ForeverPrestigeAccountDB.legacyAchievementIDs) == \"table\"" in source,
    "achievement checking initializes account-wide nested SavedVariables safely",
)
tooltip_block = source.split("local function FindPrestigeTooltipLine", 1)[1].split(
    "local eventFrame = CreateFrame", 1
)[0]
require(
    'GameTooltip:HookScript("OnTooltipSetUnit"' not in tooltip_block
    and 'pcall(hooksecurefunc, GameTooltip, "SetUnit", CaptureTooltipUnit)' in tooltip_block
    and 'pcall(hook, GameTooltip, "OnUpdate"' not in tooltip_block
    and "EnsureCurrentUnitTooltip" not in tooltip_block
    and "pcall(UnitExists, unit)" in tooltip_block
    and "pcall(UnitIsPlayer, unit)" in tooltip_block
    and 'pcall(tooltip.EnableMouse, tooltip, false)' in tooltip_block
    and 'GameTooltip.HookScript, GameTooltip, "OnShow", MakeTooltipClickThrough' in tooltip_block
    and "Do not restore the old mouse-enabled state on OnHide" in tooltip_block
    and "tooltip.__foreverPrestigeMouseWasEnabled" not in tooltip_block,
    "tooltip sharing uses a single SetUnit post-hook, avoids polling and guards clicks/restricted unit values",
)
require(
    "IsSecretValue(message)" in data_source
    and "IsSecretValue(id)" in data_source
    and "IsSecretValue(v)" in data_source,
    "data ingestion rejects restricted item links, IDs and metadata values",
)


hud_font_fn = source.split("local function ApplyPrestigeHUDFont", 1)[1].split(
    "-- HUD appearance options", 1
)[0]
require(
    'type(fontString.SetFont) ~= "function"' in hud_font_fn
    and "pcall(fontString.SetFont, fontString" in hud_font_fn
    and 'type(fontString.GetStringWidth) ~= "function"' in source,
    "HUD font operations tolerate missing FontString methods on the Forever client",
)


tooltip_add_block = source.split("local function AddPrestigeLevelToTooltip", 1)[1].split(
    "local function RefreshPrestigeTooltipForSender", 1
)[0]
require(
    tooltip_add_block.index("UnitIsUnit") < tooltip_add_block.index("GetUnitPlayerKey")
    and "if not isSelf then" in tooltip_add_block,
    "own player tooltip does not depend on readable UnitName/realm values",
)


require(
    'local isSelf = unit == "player"' in tooltip_add_block
    and "knownPlayerKey or GetUnitPlayerKey(unit)" in tooltip_add_block
    and "tooltip.__foreverPrestigeCurrentPlayerKey = key" in tooltip_add_block
    and "GameTooltip.__foreverPrestigeCurrentPlayerKey or GetUnitPlayerKey(unit)" in tooltip_refresh
    and "existingLine.SetText" in tooltip_refresh,
    "self tooltip uses the explicit player token and peer replies reuse the cached identity",
)



require(
    tooltip_block.index("MakeTooltipClickThrough(GameTooltip)") < tooltip_block.index("local function CaptureTooltipUnit")
    and tooltip_block.index("MakeTooltipClickThrough(tooltip)") < tooltip_block.index("if IsSecretValue(unit)")
    and "MakeTooltipClickThrough(tooltip)" in tooltip_block.split("local function CaptureTooltipUnit", 1)[1]
    and "MakeTooltipClickThrough(tooltip)" in tooltip_block.split('"OnHide"', 1)[1],
    "GameTooltip stays click-through for every unit type and does not restore mouse interception on hide",
)


# Settings input must have a deterministic layer above HUD widgets. Dropdowns
# are local overlays only; no full-screen button may intercept the settings UI.
menu_fn = source.split("local function CloseMenu", 1)[1].split(
    "-- ---------------------------------------------------------\n-- Form widgets", 1
)[0]
require(
    "menu.catcher" not in menu_fn
    and 'menu:SetFrameStrata("FULLSCREEN_DIALOG")' in menu_fn
    and 'menu:SetFrameLevel((UIParent:GetFrameLevel() or 0) + 120)' in menu_fn,
    "dropdowns use a bounded local overlay and never create a fullscreen click-catcher",
)
window_fn = source.split("local function BuildWindow", 1)[1].split(
    "local function RefreshActive", 1
)[0]
require(
    'frame:SetFrameStrata("FULLSCREEN_DIALOG")' in window_fn
    and 'frame:SetFrameLevel((UIParent:GetFrameLevel() or 0) + 100)' in window_fn
    and "frame:EnableMouse(true)" in window_fn,
    "main addon window has an explicit top-level mouse input layer",
)
color_picker_fn = source.split("local function OpenColorPicker", 1)[1].split(
    "local function Swatch", 1
)[0]
require(
    'picker:SetFrameLevel(UIParent:GetFrameLevel() + 140)' in color_picker_fn
    and "picker.func = Apply" in color_picker_fn
    and "picker.cancelFunc = Cancel" in color_picker_fn
    and "pcall(picker.Show, picker)" in color_picker_fn,
    "color picker is above settings and has apply/cancel callbacks",
)
toast_preview_fn = source.split("local function ToggleToastMover", 1)[1].split(
    "-- ---------------------------------------------------------\n-- Settings panels", 1
)[0]
require(
    'preview:SetFrameStrata("FULLSCREEN_DIALOG")' in toast_preview_fn
    and 'preview:SetFrameLevel((UIParent:GetFrameLevel() or 0) + 130)' in toast_preview_fn
    and "preview:Hide()" in toast_preview_fn,
    "toast preview has a bounded overlay layer and can always be dismissed",
)
settings_page_fn = source.split("local function BuildSettingsPage", 1)[1].split(
    "-- ---------------------------------------------------------\n-- Cards and grids", 1
)[0]
require(
    'item:SetScript("OnClick", function() Show(entry.key) end)' in settings_page_fn
    and "SetShown(panel.area.scroll, panelKey == key)" in settings_page_fn
    and "panels[key]:Refresh()" in settings_page_fn,
    "settings category navigation shows and refreshes the selected panel",
)
control_fns = source.split("local function Check", 1)[1].split(
    "-- ---------------------------------------------------------\n-- Vertical layout helper", 1
)[0]
require(
    'row:SetScript("OnClick", function(self)' in control_fns
    and 'slider:SetScript("OnValueChanged", function(self, value)' in control_fns
    and 'button:SetScript("OnClick", function()' in control_fns
    and "OpenMenu(button, getItems(), get(), function(item)" in control_fns
    and "OpenColorPicker(r, g, b, a or 1, hasAlpha" in control_fns,
    "checkboxes, sliders, dropdowns and color swatches are wired to settings callbacks",
)


# HUDColor must be a forward-declared local before ApplyPrestigeHUDFrame.
# Otherwise Lua resolves it as a nil global and aborts every HUD refresh at
# the frame artwork step, leaving the controls below it unapplied.
hud_color_forward = source.find("local HUDColor")
hud_frame_apply = source.find("local function ApplyPrestigeHUDFrame")
hud_color_assign = source.find("HUDColor = function(settings")
require(
    hud_color_forward >= 0
    and hud_frame_apply > hud_color_forward
    and hud_color_assign > hud_frame_apply
    and "ApplyPrestigeHUDFrame(levelFrame, level, settings)" in source,
    "Prestige HUD color helper is a forward-declared local and badge refresh receives settings",
)
require(
    'levelFrame.ring:SetVertexColor(r, g, b, a)' in source
    and 'levelFrame.ring:SetAlpha(HUDOption(settings, "prestigeLevelFrameAlpha", 1))' in source,
    "Prestige frame tint and opacity are applied after selecting milestone artwork",
)


# IsSecretValue is used by HUD text fitting long before its implementation.
# It must be forward-declared in the same lexical scope; otherwise Lua resolves
# the call to a nil global and aborts every UpdatePrestigeHUD refresh.
secret_value_forward = source.find("local IsSecretValue")
secret_value_consumer = source.find("local function FitPrestigeLevelText")
secret_value_assignment = source.find("IsSecretValue = function(value)")
require(
    secret_value_forward >= 0
    and secret_value_forward < secret_value_consumer < secret_value_assignment
    and "local function IsSecretValue(value)" not in source,
    "HUD text fitting resolves IsSecretValue through a forward-declared local helper",
)




# The Prestige number must be anchored to the center disc, with persisted X/Y
# offsets exposed as settings and included in reset/import/export profile keys.
hud_update = source.split("local function UpdatePrestigeHUD(progressOnly)", 1)[1].split(
    "local function CreatePrestigeHUD()", 1
)[0]
hud_create = source.split("local function CreatePrestigeHUD()", 1)[1].split(
    "local function SetPrestigeHUDMoveMode", 1
)[0]
level_panel = source.split("local function BuildLevelPanel", 1)[1].split(
    "local function BuildFloatingPanel", 1
)[0]
level_keys = source.split("local LEVEL_KEYS = {", 1)[1].split("\n}", 1)[0]
profile_keys = source.split("local PROFILE_KEYS = {", 1)[1].split("\n}", 1)[0]
require(
    'level.number:SetPoint("CENTER", level.background, "CENTER", 0, 0)' in hud_create
    and 'levelFrame.number:SetPoint("CENTER", levelFrame.background, "CENTER", numberOffsetX, numberOffsetY)' in hud_update
    and 'levelFrame.number:ClearAllPoints()' in hud_update
    and 'tonumber(settings.prestigeLevelNumberOffsetX) or 0' in hud_update
    and 'tonumber(settings.prestigeLevelNumberOffsetY) or 0' in hud_update,
    "Prestige number is centered on the disc by default and its live anchor uses independent X/Y offsets",
)
require(
    'profile.settings.prestigeLevelNumberOffsetX' in source
    and 'profile.settings.prestigeLevelNumberOffsetY' in source
    and '"prestigeLevelNumberOffsetX"' in level_keys
    and '"prestigeLevelNumberOffsetY"' in level_keys
    and '"prestigeLevelNumberOffsetX"' in profile_keys
    and '"prestigeLevelNumberOffsetY"' in profile_keys
    and 'OptionSlider(p, "Number position X", "prestigeLevelNumberOffsetX", 0, -40, 40, 1, Apply, PixelFormat)' in level_panel
    and 'OptionSlider(p, "Number position Y", "prestigeLevelNumberOffsetY", 0, -40, 40, 1, Apply, PixelFormat)' in level_panel,
    "Prestige number X/Y offsets are persisted, resettable, profile-exportable and editable from Level Badge settings",
)




# Floating Prestige XP stores recent visible nameplate positions and resolves them
# by the killed unit GUID if the client recycles the nameplate before XP is awarded.
floating_xp_fn = source.split("local function ShowFloatingPrestigeXP", 1)[1].split(
    "local function ShowAchievementCelebration", 1
)[0]
nameplate_helpers = source.split("NAMEPLATE_GUID_NAME_CACHE.GetUnitForGUID = function", 1)[1].split(
    "local function GetNameplateNameForGUID", 1
)[0]
require(
    "namespace.GetNamePlates" in nameplate_helpers
    and "PositionByGUID" in nameplate_helpers
    and "PositionByUnit" in nameplate_helpers
    and "NAMEPLATE_GUID_NAME_CACHE.GetScreenPositionForUnit" in nameplate_helpers
    and "local x, y = readAnchor(unitFrame)" in nameplate_helpers
    and "return readAnchor(plate)" in nameplate_helpers
    and "NAMEPLATE_GUID_NAME_CACHE.CacheVisiblePositions" in nameplate_helpers
    and "NAMEPLATE_GUID_NAME_CACHE.GetPositionForTarget" in nameplate_helpers
    and "now - (tonumber(position.time) or 0) <= 1.25" in nameplate_helpers,
    "floating XP uses recent visible nameplate position snapshots and handles child/parent frame layout",
)
require(
    'settings.xpDisplayMode == "NAMEPLATE"' in floating_xp_fn
    and "positionCache.GetPositionForTarget(targetUnit, targetGUID)" in floating_xp_fn
    and 'useNameplate = nameplateX ~= nil and nameplateY ~= nil' in floating_xp_fn
    and 'anchorPoint = useNameplate and "BOTTOM" or "CENTER"' in floating_xp_fn,
    "nameplate XP uses the killed unit's fresh/cached coordinates and retains fixed fallback only when unavailable",
)
require(
    'local function AddXPToProfile(profile, amount, source, skipAchievements, targetName, targetUnit, targetGUID)' in source
    and 'pcall(ShowFloatingPrestigeXP, amount, targetName, targetUnit, targetGUID)' in source
    and 'local function RegisterKill(profile, targetGUID, classification, creatureName, targetUnit)' in source
    and 'creatureName or "Unknown creature",\n        targetUnit,\n        targetGUID' in source
    and 'RegisterAnonymousKill(classification, nameplateUnit)' in source,
    "regular kill GUIDs and secret-GUID nameplate tokens are propagated to floating XP",
)
nameplate_update = source.split("XP_FLOATING_FRAMES.UpdateNameplatePositions = function", 1)[1].split(
    "XP_FLOATING_FRAMES.SetNameplatePositionSampling = function()", 1
)[0]
nameplate_sampling = source.split("XP_FLOATING_FRAMES.SetNameplatePositionSampling = function()", 1)[1].split(
    "-- INITIALIZATION", 1
)[0]
require(
    "self.__foreverPrestigePositionElapsed < 0.12" in nameplate_update
    and "pcall(NAMEPLATE_GUID_NAME_CACHE.CacheVisiblePositions)" in nameplate_update
    and 'settings.xpDisplayMode == "NAMEPLATE"' in nameplate_sampling
    and "settings.showFloatingXP ~= false" in nameplate_sampling
    and 'eventFrame:SetScript("OnUpdate", XP_FLOATING_FRAMES.UpdateNameplatePositions)' in nameplate_sampling
    and 'eventFrame:SetScript("OnUpdate", nil)' in nameplate_sampling
    and "XP_FLOATING_FRAMES.SetNameplatePositionSampling()" in source[source.index("addonInitialized = true"):source.index('Print("Loaded successfully.')]
    and "S().xpDisplayMode = value" in source
    and "S().showFloatingXP = value" in source,
    "nameplate coordinate sampling attaches OnUpdate only when floating XP is enabled in nameplate mode",
)


require(
    "local XP_FLOATING_FRAMES = {" in source and "active = {}," in source and "diagnostics = {" in source
    and "XP_FLOATING_FRAMES.UpdateFrame = function" in source
    and 'frame.xpText = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")' in source
    and 'frame.mobText = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")' in source
    and "XP_FLOATING_FRAMES.SetFont = function(fontString, font, size, outline)" in source
    and "XP_FLOATING_FRAMES.SetFont(frame.xpText, font, fontSize, outline)" in floating_xp_fn
    and "XP_FLOATING_FRAMES.SetFont(frame.mobText, font, math.max(8, math.floor(fontSize * 0.48)), outline)" in floating_xp_fn
    and 'frame:SetScript("OnUpdate", XP_FLOATING_FRAMES.UpdateFrame)' in source
    and "XP_FLOATING_FRAMES.AcquireFrame = function" in source
    and "for item in pairs(XP_FLOATING_FRAMES.active) do" in floating_xp_fn
    and "XP_FLOATING_ACTIVE" not in source
    and "local frame = XP_FLOATING_FRAMES.AcquireFrame()" in floating_xp_fn
    and 'frame:SetScript("OnUpdate", function(self, delta)' not in floating_xp_fn,
    "floating XP notifications reuse pooled frames and FontStrings instead of allocating UI objects for every XP event",
)

hud_progress = source.split("local function UpdatePrestigeHUD(progressOnly)", 1)[1].split(
    "local function CreatePrestigeHUD", 1
)[0]
require(
    "if progressOnly then return end" in hud_progress
    and "RefreshPrestigeUI = function(progressOnly)" in source
    and "UpdatePrestigeHUD(progressOnly == true)" in source
    and "pcall(RefreshPrestigeUI, levelsGained == 0)" in source,
    "ordinary XP gains refresh HUD values without reapplying fonts, colors, sizes and frame decoration",
)


# Prestige tooltip sharing can be disabled independently from the addon.
tooltip_add_check = source.split("local function AddPrestigeLevelToTooltip", 1)[1].split(
    "local function RefreshPrestigeTooltipForSender", 1
)[0]
general_panel = source.split("local function BuildGeneralPanel", 1)[1].split(
    "local function BuildBarPanel", 1
)[0]
require(
    'profile.settings.showPrestigeLevelTooltip = profile.settings.showPrestigeLevelTooltip ~= false' in source
    and '"showPrestigeLevelTooltip"' in source[source.index("local PROFILE_KEYS = {"):]
    and 'Check(L.content, "Prestige Level in player tooltips"' in general_panel
    and 'S().showPrestigeLevelTooltip = value' in general_panel
    and 'if not value and GameTooltip' in general_panel
    and 'if not GetNotificationSettings().showPrestigeLevelTooltip then return end' in tooltip_add_check,
    "Prestige player-tooltip display is enabled by default and has an independent setting toggle",
)

local_player_tooltip_hook = source.split("local function InstallPrestigeTooltipSharing", 1)[1].split(
    "local eventFrame = CreateFrame", 1
)[0]
require(
    "local function AddLocalPlayerFrameTooltip()" in local_player_tooltip_hook
    and 'pcall(AddPrestigeLevelToTooltip, tooltip, "player")' in local_player_tooltip_hook
    and "HookLocalPlayerFrame(_G.PlayerFrame)" in local_player_tooltip_hook
    and "HookLocalPlayerFrame(_G.PlayerFrameHealthBar)" in local_player_tooltip_hook
    and "HookLocalPlayerFrame(_G.PlayerFrameManaBar)" in local_player_tooltip_hook
    and "HookLocalPlayerFrame(_G.PlayerFramePortrait)" in local_player_tooltip_hook,
    "the local PlayerFrame explicitly adds the local Prestige Level using the player token",
)


# XP UI, floating notifications and event dispatch must be isolated from the core XP award.
xp_award = source.split("local function AddXPToProfile", 1)[1].split(
    "-- =========================================================\\n-- ACHIEVEMENT SYSTEM", 1
)[0]
require(
    "diagnostics.awards = diagnostics.awards + 1" in xp_award
    and "pcall(RefreshPrestigeUI, levelsGained == 0)" in xp_award
    and "pcall(ShowFloatingPrestigeXP, amount, targetName, targetUnit, targetGUID)" in xp_award
    and "pcall(CheckAchievements, profile)" in xp_award,
    "core XP awards persist and refresh the HUD even if optional UI, floating text or achievement code throws",
)

hud_function = source.split("local function UpdatePrestigeHUD(progressOnly)", 1)[1].split(
    "local function CreatePrestigeHUD", 1
)[0]
require(
    "if not PRESTIGE_HUD.bar then return end" in hud_function
    and "if levelFrame then levelFrame.number:SetText(FormatNumber(level)) end" in hud_function
    and "if not levelFrame then return end" in hud_function,
    "XP bar updates independently when the decorative Prestige level orb is unavailable",
)

refresh_function = source.split("RefreshPrestigeUI = function(progressOnly)", 1)[1].split(
    "end -- do (user interface)", 1
)[0]
require(
    refresh_function.index("UpdatePrestigeHUD(progressOnly == true)") < refresh_function.index("pcall(RefreshActive)"),
    "HUD progress is refreshed before a potentially failing open-window refresh",
)

require(
    'elseif debugCommand == "xp" then' in source
    and "XP PIPELINE DIAGNOSTICS" in source
    and '"Kill events received: PARTY_KILL "' in source
    and '"Quest events: COMPLETE "' in source,
    "the XP debug command reports awards, quest/kill events, HUD state and runtime errors",
)

require(
    "pcall(HandlePartyKill, attackerGUID, targetGUID)" in source
    and "pcall(HandleUnitDied, targetGUID)" in source
    and "pcall(HandlePlayerTargetDied)" in source
    and "pcall(HandleUnitFlags, unit)" in source,
    "runtime errors from kill-event handlers are captured instead of silently aborting event processing",
)

print("All ForeverPrestige static regression checks passed.")


# The achievement audio is shipped inside the addon package.
sound_defaults = source.split("local function InitializeProfile", 1)[1].split(
    "local function InitializeDatabase", 1
)[0]
require(
    "profile.settings.useDefaultAchievementSound = profile.settings.useDefaultAchievementSound ~= false" in sound_defaults,
    "bundled achievement sound is enabled by default for new and existing profiles",
)

sound_options = source.split("local function BuildAchievementSoundOptions()", 1)[1].split(
    "local function GetAchievementSoundOption", 1
)[0]
require(
    "for key, soundKitID in pairs(SOUNDKIT) do" in sound_options
    and 'type(key) == "string" and type(soundKitID) == "number" and soundKitID > 0' in sound_options
    and "table.sort(options" in sound_options,
    "custom achievement sounds are generated from named numeric SOUNDKIT entries",
)

sound_play = source.split("local function PlayAchievementSound(preview)", 1)[1].split(
    "local XP_FLOATING_FRAMES", 1
)[0]
require(
    '"Interface\\\\AddOns\\\\ForeverPrestige\\\\AchievmentSound1.ogg"' in sound_play
    and '"SFX"' in sound_play
    and "if settings.useDefaultAchievementSound ~= false then" in sound_play
    and "GetAchievementSoundKit(settings)" in sound_play,
    "default mode plays the bundled OGG and custom mode uses the selected SoundKit",
)

dropdown_fn = source.split("local function Dropdown(parent", 1)[1].split(
    "local function OpenColorPicker", 1
)[0]
sound_panel = source.split("local function BuildSoundPanel(parent)", 1)[1].split(
    "local PROFILE_KEYS", 1
)[0]
require(
    "frame.SetEnabled = function(self, enabled)" in dropdown_fn
    and "button:EnableMouse(enabled)" in dropdown_fn
    and "button:SetAlpha(enabled and 1 or 0.42)" in dropdown_fn
    and "if frame.enabled == false then return end" in dropdown_fn
    and '"Use bundled ForeverPrestige achievement sound"' in sound_panel
    and "soundDropdown:SetEnabled(not value)" in sound_panel
    and "soundDropdown:SetEnabled(not S().useDefaultAchievementSound)" in sound_panel
    and '"Play preview"' in sound_panel,
    "default sound switch greys and disables custom selection while leaving preview available",
)

profile_keys = source.split("local PROFILE_KEYS = {", 1)[1].split("\\n}", 1)[0]
require(
    '"useDefaultAchievementSound"' in profile_keys and '"achievementSound"' in profile_keys,
    "default/custom sound mode is included in UI profile export and import",
)

minimap_defaults = source.split("local function InitializeProfile", 1)[1].split(
    "local function InitializeDatabase", 1
)[0]
minimap_ui = source.split("UI.CreateMinimapButton = function()", 1)[1].split(
    "RefreshPrestigeUI = function(progressOnly)", 1
)[0]
general_settings = source.split("local function BuildGeneralPanel(parent)", 1)[1].split(
    "local function BuildBarPanel", 1
)[0]
minimap_profile_keys = source.split("local PROFILE_KEYS = {", 1)[1].split("\\n}", 1)[0]
require(
    "profile.settings.showMinimapButton = profile.settings.showMinimapButton ~= false" in minimap_defaults
    and "profile.settings.minimapButtonAngle = tonumber(profile.settings.minimapButtonAngle) or 45" in minimap_defaults,
    "the minimap button is enabled by default and its position is saved per character",
)
require(
    'CreateFrame("Button", "ForeverPrestigeMinimapButton", Minimap)' in minimap_ui
    and r'Interface\\AddOns\\ForeverPrestige\\icon.tga' in minimap_ui
    and r'Interface\\Minimap\\MiniMap-TrackingBorder' in minimap_ui
    and 'button:RegisterForDrag("LeftButton")' in minimap_ui
    and 'button:SetScript("OnDragStart"' in minimap_ui
    and 'button:SetScript("OnDragStop"' in minimap_ui
    and 'OpenPrestigeUI("settings")' in minimap_ui
    and 'OpenPrestigeUI(nil, true)' in minimap_ui,
    "the native minimap button has the addon icon, tracking border, drag positioning and left/right click actions",
)
require(
    '"Minimap button"' in general_settings
    and "if UI.UpdateMinimapButton then UI.UpdateMinimapButton() end" in general_settings
    and '"showMinimapButton"' in minimap_profile_keys
    and '"minimapButtonAngle"' in minimap_profile_keys,
    "minimap visibility and position are exposed in settings and included in UI profiles",
)
require(
    "if UI.CreateMinimapButton then UI.CreateMinimapButton() end" in source
    and "if UI.UpdateMinimapButton then UI.UpdateMinimapButton() end" in source,
    "the minimap button is created with the main window and updated after imported settings",
)
