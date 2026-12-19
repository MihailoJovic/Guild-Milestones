-- WoW: Forever-style client: modern engine, but Classic-style skills only through C_SkillInfo,
-- and names are "First Surname": UnitName("player") gives "Stronk", the roster and chat say "Stronk Bmf".
dofile("wowstub.lua")
function GetProfessions() return nil end          -- exists, but lists nothing
GetNumSkillLines, GetSkillLineInfo = nil, nil
W.skillRows = {
    { skillName = "Professions", isHeader = true }, { skillName = "Alchemy", skillRank = 140 },
    { skillName = "Weapon Skills", isHeader = true }, { skillName = "Swords", skillRank = 145 },
}
C_SkillInfo = {
    GetNumSkillLines = function() return #W.skillRows end,
    GetSkillLineInfo = function(i) return W.skillRows[i] end,
}

-- the real situation on the owner's PC (2026-11-11)
W.me = "Stronk"
function UnitGUID() return "Player-1-0001" end
local function row(name, level, class, guid)
    local r = { name, "Member", 4, level, class, "Zone", "", "", true, 0, class:upper() }
    r[17] = guid
    return r
end
W.roster = { row("Stronk Bmf", 32, "Warrior", "Player-1-0001"), row("Nevidjeno Crn", 31, "Paladin", "Player-1-0002"),
             row("Tic Tac", 39, "Priest", "Player-1-0003") }
LOOT_ITEM_SELF = "You receive loot: %s."

local logging = false
function LoggingChat(on) if on ~= nil then logging = on end return logging end
GuildMilestonesConfig = { levels = "10,20", cap = 60, tiers = "75", chatlog = 1 }   -- what the app writes on its PC
W.loadAddon()
W.fire("PLAYER_LOGIN"); W.run()
check("chat logging switched on where the app runs", logging == true and W.printed("chat logging switched on"))
W.clear()

W.skillRows[2].skillRank = 150
W.skillRows[4].skillRank = 150
W.fire("SKILL_LINES_CHANGED"); W.run()
check("forever: tier read through C_SkillInfo", #W.chat == 1 and W.chat[1].text:find("Alchemy"), #W.chat)
check("forever: weapon skill ignored", not (W.chat[1] and W.chat[1].text:find("Swords")))

-- my full guild name is found through the roster, so the app and guildmates can match it
W.clear(); W.fire("PLAYER_LEVEL_UP", 20); W.run()
check("chat line uses the short name", W.chat[1] and W.chat[1].text == "Stronk just hit level 20! Congrats!", W.chat[1] and W.chat[1].text)
check("hidden message uses the full name", W.addon[1] and W.addon[1].text == "L|Stronk Bmf|20", W.addon[1] and W.addon[1].text)

-- my own hidden message comes back signed "Stronk Bmf": it must not be stored a second time
GuildMilestonesDB.events = nil
W.fire("ENCOUNTER_END", 1, "Relic Guardian", 1, 5, 1); W.run()
local mine = GuildMilestonesDB.events[1]
check("my boss kill recorded under my full name", mine and mine:match("^B|Stronk Bmf|%d+|Relic Guardian|5|$"), mine)
W.fire("CHAT_MSG_ADDON", "GMS1", "E|" .. mine, "GUILD", "Stronk Bmf")
check("my own echo isn't stored twice", #GuildMilestonesDB.events == 1, #GuildMilestonesDB.events)

-- a guildmate's announcement, read straight from guild chat (the hidden channel never brought it)
GuildMilestonesDB.events = nil
W.fire("CHAT_MSG_GUILD", "Nevidjeno and friends defeated Relic Guardian!", "Nevidjeno Crn")
local ev = GuildMilestonesDB.events and GuildMilestonesDB.events[1]
check("boss kill read from guild chat", ev and ev:match("^B|Nevidjeno Crn|%d+|Relic Guardian||$"), ev)
W.fire("CHAT_MSG_ADDON", "GMS1", "E|B|Nevidjeno Crn|1800000000|Relic Guardian|5|", "GUILD", "Nevidjeno Crn")
check("same kill on the hidden channel isn't counted twice", #GuildMilestonesDB.events == 1, #GuildMilestonesDB.events)
W.fire("CHAT_MSG_GUILD", "Tic just hit level 40! Congrats!", "Tic Tac")
check("level-up read from guild chat", GuildMilestonesDB.heard[#GuildMilestonesDB.heard]:match("^Tic Tac|L|40|"))
W.fire("CHAT_MSG_GUILD", "Tic reached Expert (150) in Tailoring!", "Tic Tac")
check("skill tier read from guild chat", GuildMilestonesDB.heard[#GuildMilestonesDB.heard]:match("^Tic Tac|S|Tailoring|150|"))
W.fire("CHAT_MSG_GUILD", "Tic looted |cnIQ4:|Hitem:12345::::::::40:::::|h[Shiny Staff]|h|r! (Epic, ilvl 45)", "Tic Tac")
ev = GuildMilestonesDB.events[#GuildMilestonesDB.events]
check("loot read from guild chat", ev:match("^I|Tic Tac|%d+|12345|4:0|Shiny Staff$"), ev)
W.fire("CHAT_MSG_GUILD", "Tic is now riding an epic mount!", "Tic Tac")
check("mount read from guild chat", GuildMilestonesDB.events[#GuildMilestonesDB.events]:match("^M|Tic Tac|%d+|epic||$"))
local n = #GuildMilestonesDB.events
W.fire("CHAT_MSG_GUILD", "anyone up for Deadmines?", "Tic Tac")
W.fire("CHAT_MSG_GUILD", "Stronk and friends defeated Relic Guardian!", "Stronk Bmf")
check("normal chat and my own lines are ignored", #GuildMilestonesDB.events == n)

-- v0.11.5: crafting materials stay out of guild chat by default, and /gms ignore
local classOf = { [7076] = 7, [12808] = 7, [12361] = 3, [9446] = 2 }      -- Essence of Earth, Essence of Undeath, Blue Sapphire, a sword
function GetItemInfoInstant(link)
    local id = tonumber(tostring(link):match("|Hitem:(%d+)"))
    return id, "", "", "", 0, classOf[id] or 4, 0
end
local function blue(id, name) return "|cnIQ3:|Hitem:" .. id .. "::::::::40:::::|h[" .. name .. "]|h|r" end
local function loot(id, name)
    W.clear(); GuildMilestonesDB.events = nil
    W.fire("CHAT_MSG_LOOT", "You receive loot: " .. blue(id, name) .. "."); W.run()
    return W.chat[1] and W.chat[1].text
end
check("blue crafting material not announced", loot(7076, "Essence of Earth") == nil, W.chat[1] and W.chat[1].text)
check("but still recorded for Discord", GuildMilestonesDB.events and GuildMilestonesDB.events[1]:match("^I|Stronk Bmf|%d+|7076|3:"))
check("blue gem not announced either", loot(12361, "Blue Sapphire") == nil)
check("blue gear still announced", loot(9446, "Electrocutioner Leg") and W.chat[1].text:find("Electrocutioner Leg", 1, true))
GuildMilestonesDB.settings.lootMats = true
check("materials back on when you want them", loot(12808, "Essence of Undeath") ~= nil)
GuildMilestonesDB.settings.lootMats = nil

W.clear(); SlashCmdList["GUILDMILESTONES"]("ignore " .. blue(9446, "Electrocutioner Leg"))
check("ignore confirms", W.printed("Electrocutioner Leg won't be announced"), W.out[1])
check("ignored item stays quiet", loot(9446, "Electrocutioner Leg") == nil)
W.clear(); SlashCmdList["GUILDMILESTONES"]("ignore")
check("ignore list shows it", W.printed("Never announced: Electrocutioner Leg"), W.out[1])
W.clear(); SlashCmdList["GUILDMILESTONES"]("unignore 9446")
check("unignore by number", W.printed("will be announced again"), W.out[1])
check("announced again", loot(9446, "Electrocutioner Leg") ~= nil)

-- v0.11.7: item level, profiles and the roll call
local function profile(name)
    for _, r in ipairs(GuildMilestonesDB.profiles or {}) do if r:match("^([^|]*)") == name then return r end end
end
GetAverageItemLevel = function() return 51.4, 48.6 end           -- (overall, equipped) like the character sheet
check("item level from the game", W.ns.ItemLevel() == 49, W.ns.ItemLevel())
GetAverageItemLevel = nil
local gear = { [1] = 50, [5] = 52, [16] = 60 }                       -- head, chest, a two-hander; the rest empty
function GetInventoryItemLink(_, slot) return gear[slot] and ("|Hitem:" .. (90000 + slot) .. "::|h[x]|h") or nil end
C_Item = { GetDetailedItemLevelInfo = function(link) return gear[tonumber(link:match("|Hitem:(%d+)")) - 90000] end }
local realInstant = GetItemInfoInstant
GetItemInfoInstant = function(link)
    local slot = tonumber(tostring(link):match("|Hitem:(%d+)")) - 90000
    return 0, "", "", slot == 16 and "INVTYPE_2HWEAPON" or "INVTYPE_HEAD", 0, 2, 0
end
check("item level worked out slot by slot (two-hander counts twice)", W.ns.ItemLevel() == math.floor((50 + 52 + 60 + 60) / 16 + 0.5), W.ns.ItemLevel())

W.clear(); W.ns.SendProfile(true); W.run()
local sent
for _, m in ipairs(W.addon) do if m.text:match("^P|") then sent = m.text end end
check("my profile is shared", sent and sent:match("^P|Stronk Bmf|14||0%.%d+%.%d+$"), sent)
check("and saved for the spreadsheet", profile("Stronk Bmf") and profile("Stronk Bmf"):match("^Stronk Bmf|14|0%.%d+%.%d+|%d+$"), profile("Stronk Bmf"))

W.fire("CHAT_MSG_ADDON", "GMS1", "P|Tic Tac|57|ony,mc|0.11.7", "GUILD", "Tic Tac")
check("a guildmate's item level is saved", profile("Tic Tac") and profile("Tic Tac"):match("^Tic Tac|57|0%.11%.7|%d+$"), profile("Tic Tac"))
local tic
for _, r in ipairs(GuildMilestonesDB.keys) do if r:match("^Tic Tac|") then tic = r end end
check("and their attunements", tic and tic:match("^Tic Tac|ony,mc|"), tic)

W.fire("CHAT_MSG_ADDON", "GMS1", "V|0.10.1", "GUILD", "Nevidjeno Crn")
check("an older copy is recorded as running the addon", profile("Nevidjeno Crn") and profile("Nevidjeno Crn"):match("^Nevidjeno Crn||0%.10%.1|"), profile("Nevidjeno Crn"))
W.fire("CHAT_MSG_ADDON", "GMS1", "P|Nevidjeno Crn|44||0.11.7", "GUILD", "Nevidjeno Crn")
check("later item level fills in", profile("Nevidjeno Crn"):match("^Nevidjeno Crn|44|0%.11%.7|"), profile("Nevidjeno Crn"))

W.clear(); W.fire("CHAT_MSG_ADDON", "GMS1", "R|0.11.7", "GUILD", "Tic Tac"); W.run()
local replied = false
for _, m in ipairs(W.addon) do if m.text:match("^P|Stronk Bmf|") then replied = true end end
check("roll call answered with my profile", replied)
W.clear(); W.fire("CHAT_MSG_ADDON", "GMS1", "R|0.11.7", "GUILD", "Nevidjeno Crn"); W.run()
check("but only once a minute, whoever asks", #W.addon == 0, #W.addon)

gear[3] = 58                                                          -- put on shoulders
W.clear(); W.fire("PLAYER_EQUIPMENT_CHANGED", 3, false); W.fire("PLAYER_EQUIPMENT_CHANGED", 3, false); W.run()
local updates = 0
for _, m in ipairs(W.addon) do if m.text:match("^P|") then updates = updates + 1 end end
check("a gear change shares the new item level once", updates == 1 and profile("Stronk Bmf"):match("^Stronk Bmf|18|"), updates .. " " .. profile("Stronk Bmf"))
C_Item, GetInventoryItemLink, GetItemInfoInstant = nil, nil, realInstant

-- v0.11.9: Forever blocks reading Guild Info in combat (ADDON_ACTION_BLOCKED), so never try then
local reads = 0
function GetGuildInfoText() reads = reads + 1; return "[GMS L=10,20 C=60 T=75]" end
InCombatLockdown = function() return true end
W.fire("GUILD_ROSTER_UPDATE"); W.fire("GUILD_ROSTER_UPDATE")
check("no Guild Info read during combat", reads == 0, reads)
InCombatLockdown = function() return false end
W.ns.ForgetGuildInfoRead()                                            -- pretend a minute has passed since login
W.fire("GUILD_ROSTER_UPDATE")
check("read again once out of combat", reads == 1, reads)
W.fire("GUILD_ROSTER_UPDATE"); W.fire("GUILD_ROSTER_UPDATE")
check("at most once a minute", reads == 1, reads)
InCombatLockdown = nil

-- the troubleshooting log
W.clear(); SlashCmdList["GUILDMILESTONES"]("debug")
check("/gms debug shows who I am and what arrived", W.printed("you are 'Stronk Bmf'") and W.printed("Read from guild chat: 5"), W.out[1])
os.exit(W.summary() == 0 and 0 or 1)
