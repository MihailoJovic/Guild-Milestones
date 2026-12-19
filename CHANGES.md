# What's new

## v0.11.9
**No more "AddOn GuildMilestones tried to call a protected function" errors during fights.**
- WoW: Forever doesn't let addons read the Guild Info text during combat. The addon now waits until the fight is over, and reads it at most once a minute.
- /gms publish politely waits for the fight to end, too.

## v0.11.8
**Guild news reaches Discord within minutes, without a /reload.**
- The app now also reads WoW's chat log, which the game writes every few minutes while you play. Level-ups, loot, boss kills, mounts and deaths that the addon announces in guild chat reach Discord from there.
- On the app's PC the addon switches chat logging on by itself. Members' PCs are left alone.
- Nothing is posted twice: when the addon's own file catches up after a /reload, the app recognises the same news.
- A very big chat log is set aside as WoWChatLog.old.txt (only while WoW isn't using it).
- Turn it off in the app: Game & addon → "Read guild news from the chat log".

## v0.11.7
**Item levels for the whole guild, and you hear from everyone who's online.**
- Each player's addon now shares their average equipped item level: at login, after a gear change, and every 20 minutes.
- Roll call: when you log in, everyone online with the addon answers with their item level, attunements and addon version. You no longer miss people who logged in before you.
- The addon remembers which version each guildmate runs, so you can tell "doesn't have the addon" from "not heard from yet".
- Everything is saved in the addon's file, ready for your spreadsheet.

## v0.11.6
**Guild Milestones is now made for WoW: Forever only.**
- The addon no longer lists Midnight, so CurseForge and the game show it as a WoW: Forever addon (1.60.1).
- The addon carries its CurseForge project number, so the CurseForge app recognises copies installed from the zip and can update them.
- New versions now reach CurseForge automatically when they're released.

## v0.11.5
**Crafting materials are no longer announced in guild chat, and you can silence any item.**
- Blue (or better) ore, cloth, herbs, gems and other crafting materials stay out of guild chat by default. Want them back? /gms → Settings → Crafting materials → On.
- New /gms ignore: shift-click an item after it, and that item is never announced again. /gms ignore on its own lists them, /gms unignore takes one off.
- Discord still gets everything, as before.

## v0.11.4
**Guildmates' announcements are now read from guild chat, and Forever names match up.**
- Your addon now also reads guildmates' announcement lines in guild chat (level-ups, bosses, loot, mounts, deaths), so news reaches Discord even when the game blocks the hidden addon channel, which it does in dungeons.
- WoW: Forever names are "First Surname". The addon only knew your first name, so your own news was stored twice and the app couldn't match it to the roster. Fixed: everything now uses your full guild name.
- That mix-up let a flight path count as an epic mount. It's removed from the Hall of Fame, and nobody under level 50 gets an epic mount post.
- The "can the addon post to guild chat by itself?" check now recognises your own lines, so the Post bar only shows up when it's really needed.
- New /gms debug: shows what the addon sent and received this session, to help track down anything missing.

## v0.11.3
**Flight paths no longer count as an epic mount, and the boards only show your current guild.**
- Taking a flight path (like the hippogryph to Darkshore) was mistaken for an epic mount. Fixed: flight paths are ignored, a mount has to be seen twice in a row, and nobody under level 30 gets a mount post. The wrong one is forgotten, so it never reaches Discord.
- The Race to 60 and the other boards only show people who are in the guild right now. Characters from an old guild, or people who left, drop off (and come back quietly if they rejoin).
- Shared mode now shares attunements, Looking-for-group notes and the guild name, so those boards update too.
- The app never replaces a newer addon with an older one.

## v0.11.2
**The app now notices when you play WoW: Forever but it's still watching another game.**
- If another game folder (like _forever_) has newer addon data than the one the app watches, Home shows a gold banner with a Switch button. Clicking Start asks too.
- "Find it for me" lists the game you played most recently first, with when the addon last saved there.
- Includes everything from v0.11.1 below (guild chat on Forever with one click).

## v0.11.1
**Guild chat announcements work on WoW: Forever again, with one click.**
- Forever (and Midnight since patch 12.1.5) silently drops guild chat that an addon sends by itself. The addon now notices this and puts your announcements on a small Post bar. One click posts one line. Typing /gms post works too.
- The Post bar sits just above your chat box, hides during combat, and can be dragged anywhere (right-click puts it back). The GM minimap button shows how many lines are waiting.
- Games that still allow it keep posting by themselves, like before.
- The addon is marked as up to date for Midnight 12.1.5.

## v0.11.0
**Hall of Fame, mounts, attunements, guild goals, a Friday MVP vote and a tidy boards channel.**
- 🏆 Hall of Fame board: every guild first, like first to 60, first mount, first epic, first boss kills, first attunements and maxed professions. A guild first also gets its own gold post.
- 🐎 Mounts: your first mount and your epic mount get a big post (and a line in guild chat).
- 🔑 Attunements & keys: a board showing who's ready for Onyxia, Molten Core and Blackwing Lair, and who holds the dungeon keys. In game, there's a new Raids & Keys tab.
- 🎯 Guild goals: set "everyone to level 40 by 9 Dec" or "10 attuned to Molten Core" in the app. Progress bars show on the Race board, in the digest and in game.
- 🏅 Friday MVP vote: a Discord poll with the week's top five.
- 🏁 "Road to 60" card when someone hits the cap: days it took, bosses, epics, deaths and their guild firsts.
- 🧰 Crafters board in Discord, and a name search in the game's Crafters tab.
- 🧭 Looking for group: tick what you'd like to do in the game's new Groups tab. Guildmates see it in game and on a quiet Discord board for 90 minutes.
- 🪦 Hardcore guilds: deaths get a farewell post and a Fallen Heroes board. On Hardcore realms the addon shares deaths automatically.
- Every post now shows as "Guild Milestones" with the GM icon, whatever your webhook is called.
- "Tidy the boards channel" puts all boards back in order, top to bottom.
- The Discord page walks you through the two channels and webhooks you need.

## v0.10.1
**New Guild Milestones icon, tidier switches, and the .exe is one click away.**
- The new GM banner icon is on the app, the tray, the desktop shortcut and the in-game minimap button.
- Switches now line up with their text.
- Running the Python version? Game & addon has a "Get the .exe version" button: it downloads the app and puts a shortcut on your desktop.
- Running the .exe? There's a "Desktop shortcut" button.
- "Start with Windows" always shows what Windows really does, and it's off unless you turn it on.
- You never need to build anything: GitHub makes the .exe for every release. The build script moved to the dev folder.

## v0.10.0
**Guild Milestones is now one .exe: no Python needed, and it lives by your clock.**
- Download GuildMilestones.exe from GitHub and double-click it. That's the whole install. It updates itself, too.
- The app can sit in the system tray (the GM icon by the clock) and start with Windows, so it's always watching.
- If something breaks while it's tucked away, Windows shows you a notification.
- The update button now sits at the bottom left, above the status line, and is always there.
- The Home checklist buttons now do the step for you: find the game folder, install the addon, and so on.
- Pages scroll with a proper scrollbar.
- Posts reach Discord faster: the app checks the addon's file every 2 seconds.
- In game: a GM button by the minimap (click to open, right-click for settings, drag to move it).
- In game: hover any setting to see what it does, and a short welcome the first time you log in.
- New GM icon for the app, the tray and the addon.

## v0.9.0
**A brand-new look, an in-game window, a Race to 60 board and weekly awards.**
- The app has a new design: a sidebar, a Home page with a setup checklist and this week's numbers, and switches instead of tick boxes.
- New Discord page that explains where posts go, with step-by-step webhook setup, a feed channel and a boards channel.
- "Send examples of every post" shows you each kind of Discord post (with made-up names) before your guild sees them.
- Webhook links are hidden behind dots, and the app tells you if a pasted link isn't a webhook.
- In game, /gms now opens the Guild Milestones window: your progress, the guild's Race to 60, crafters, the week and your settings.
- Pop-ups in game when a guildmate hits a milestone, loots an epic or the group downs a boss (can be switched off).
- The update check no longer says "up to date" when your copy is newer than GitHub.
- New 🏁 Race to 60 board in Discord: everyone's level, who hit each milestone first, and a progress bar for the whole guild. It edits itself, like the digest.
- The weekly digest now hands out awards: 💎 Loot Goblin, ⚔️ Boss Hunter, 📜 Quest Machine and 💀 Darwin Award (only for people who share their deaths).
- "Welcome back" posts when a friend returns after two weeks or more.
- A boss kill is now one Discord post naming everyone who was there, not one post per person. Only the group leader shouts it in guild chat.
- Smaller posts (loot below epic, deaths, quests, skill tiers) arrive quietly, without pinging phones.
- Fixed the digest button: a failed announcement no longer stops the digest, and nothing is posted twice after a hiccup.
- The app waits when Discord says "too many requests", and tells you plainly if your webhook was deleted.
- Your webhook address is no longer saved in the app's memory file (or sent to the shared service).
- Settings are saved safely, so a crash can't wipe them.
- "Find it for me" now lists every game folder it finds, so you can pick the WoW: Forever one.
- "Skip what the addon shouted" now starts off. Turn it on only if you can see guild chat in your Discord.
- Addon: works with the modern item links on WoW: Forever, reads professions the Forever way, waits out chat restrictions in dungeons, and handles names like "First Surname".
- Addon: tells you in your own chat window when a guildmate has a newer version.
- Addon: `/gms save` now asks you to type `/reload` (WoW: Forever doesn't let addons reload for you).
- An officer's alt in another guild no longer mixes that guild into your Discord.
- After an update, the old app window closes properly.

## v0.8.1
**The digest button now tells you exactly what happened.**
- "Post / refresh the digest now" shows a pop-up with the result, including Discord's own error message if it refuses.
- The weekly digest can no longer grow past Discord's size limit.

## v0.8.0
**The weekly digest now has a leaderboard.**
- New 🏆 Leaderboard in the weekly digest: top three for rare-or-better drops and for boss kills.
- `/gms week` in game shows the same leaderboard.

## v0.7.2
**Fixed the "Copy the Guild Info line" button.**
- It now really copies the line, and also shows it in a small window you can select from.

## v0.7.1
**Loot and boss kills now get rich Discord posts.**
- Loot posts show the item's icon, quality colour, item level and a link to its page.
- Boss kills get their own post. Deaths and quest turn-ins are optional.
- The addon shares these events between members, so an officer's app sees everyone who's online.

## v0.7.0
**A new settings screen, plus loot, boss, death and quest announcements.**
- Rare-or-better loot is announced with the item link, its quality and item level.
- Boss kills, deaths and quest turn-ins are optional, and each player picks their own.
- The settings screen now has simple < value > pickers, laid out like the DOINK one.
- Announcements are capped so a loot burst can't flood guild chat.

## v0.6.1
**Set your milestones once in the app and every member's addon follows.**
- The milestone levels, level cap and skill tiers you set in the app now reach everyone's addon automatically, through the guild's Info text.
- The addon's settings panel is simpler: members only choose whether to announce and where. The guild decides which milestones count.
- New `/gms guild` shows what your guild chose, and `/gms publish` pushes the app's settings into Guild Info (officers).
- New **Copy the Guild Info line** button in the app, as a backup.

## v0.6.0
**The addon now announces milestones live in guild chat.**
- Level and profession milestones are shouted in guild chat by the addon itself, so friends just install it and leave it on.
- In-game settings panel (Esc > Options > AddOns), plus `/gms options`, `/gms crafters <profession>` and `/gms week`.
- The app skips posts the addon already shouted, and Discord embeds use class colours.
- Shorter "What's new" in the update dialog.


## v0.5.1
**Updates are easier to trust and easier to troubleshoot.**
- **Check for updates** now always tells you what it found, right on the Setup tab: the version on GitHub, the version you have, and when it checked. No more silence.
- The check skips GitHub's cache, so a new version shows up straight away instead of after a few minutes, and it has a backup route if the first one is blocked.
- The Setup tab shows which folder this copy of the app runs from, so you can tell which copy you're looking at.
- Problems are written to `%APPDATA%\GuildMilestones\error.log` instead of disappearing, and a broken window callback no longer freezes the app's background work.

## v0.5.0
**Shared mode: several officers can run the app without double posts.**
- New **Shared mode** tab. Everyone's app checks in with one small online notebook (a free Google Apps Script the guild leader sets up once, see `shared/SETUP.md`).
- Only one app announces at a time: the **Announcer**. The others show **Standby (Name is announcing)**.
- If the Announcer closes the app, goes offline, or keeps failing to post to Discord, another officer takes over automatically (within about 3 minutes, or right away when the Announcer clicks Stop).
- The notebook also holds the shared memory (levels, "firsts", weekly stats, the digest message), so a new Announcer carries on without repeats.
- Every officer's game data is shared too, so the Announcer always uses the freshest snapshot from anyone.
- If the app can't reach the shared service, it stays quiet rather than risk double posts.
- If posting fails several times in a row, the Announcer steps aside for 10 minutes. An announcement that couldn't be posted is skipped, never repeated.
- The Update dialog now shows what's new, taken from this file.
- Solo use is unchanged. Shared mode is off by default.

## v0.4.0
- One-click **Update to vX** button. The app checks GitHub and updates itself.

## v0.3.0
- Pick your game folder once. The app finds the addon's file and installs or updates the addon for you.
- Settings and memory now live in `%APPDATA%\GuildMilestones`, so replacing the app never wipes them.

## v0.2.0
- New window app with tabs, plus first in the guild, first of a class, max level, profession skill tiers, welcome posts, newcomer tips and the self-updating weekly digest.
