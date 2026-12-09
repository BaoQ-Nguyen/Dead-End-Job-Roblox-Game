# Moving the game place under the "Nightweaver Studio" Community - guide
Written by: Publisher. Date: 2026-12-09. Facts checked on 2026-12-09 (sources at the bottom).

> **DONE 2026-12-09 ~23:31:** Bao transferred "Dead End Job" to Nightweaver Studio (Community ID 777836681) using Path A. Still private. Labels in Path A below corrected to what his screen showed.
>
> **Producer check (2026-12-09):** the official ownership-transfer page was re-read independently. It confirms user→group transfer, IDs/URL kept, verified email, 30-day re-transfer wait, 7-day request expiry, and the button names below. It does **not** mention cost: "free" comes from Roblox's Dec 2024 announcement. "No transfer back to a personal account" comes from a DevForum staff reply, not the docs page.

## Summary and recommendation
- **Yes, Roblox lets you transfer an existing experience from a personal account to a Community you can publish to. It is free** (the old paid process was removed, announced Dec 2024) and the experience **keeps its place ID, universe ID and URL**.
- **Recommendation: use the transfer (Path A).** Our place is empty and private, so nothing real can be lost, the IDs stay the same, and we don't leave a stray "Dead End Job" place on Bao's personal account (Roblox has no real "delete", only archive).
- Fallback: publish a fresh experience under the Community (Path B). It works too, but the exact Studio click path is only confirmed by DevForum users, not by the current official docs (see UNCONFIRMED).
- Why the Community matters: for a personal-account experience, Team Create **Edit** access can only be given to Roblox **friends**; for a Community-owned experience, anyone with the right Community role can edit. So teammates need the move.
- Note: Roblox's docs now say "game" and "group" in many places; the website says "experience" and "Community". Same things.

## Before you start (both paths)
1. Bao's Roblox email must be **verified** (Settings > Account Info). The transfer needs it for both sender and receiver (he is both).
2. Bao should have two-step verification on (Roblox requires it for some Community permissions; the docs do not list which ones, **UNCONFIRMED**). Recommended anyway.
3. Our place uses no private ModuleScript/InsertService assets, packages or Open Cloud keys yet (empty map, code is in Git). Quick check in Studio: nothing to do. If any appear later, they must be moved to the Community first.

## Path A (recommended): transfer the existing experience
Where: Creator Hub, https://create.roblox.com/dashboard/creations. Be on your **personal account** in the account switcher (top-left).

1. Open **Creations** and click the **Dead End Job** experience tile.
2. In the left menu go to **Publish Settings > Game details** (older wording: Configure > Settings). Scroll down to **Owner**: the button there is labelled **Transfer Experience** (docs call it "Initiate ownership transfer"; label seen on Bao's screen 2026-12-09).
3. Click **Transfer Experience**. A **Transfer Details** window explains what happens. Read it, tick/acknowledge, click **Next**.
4. Pick **Nightweaver Studio** in the group list (you only see Communities where you can publish experiences; as owner you can).
5. Type the experience name exactly (Dead End Job) to confirm, then click **Initiate transfer**. The Content Settings page now shows a pending transfer. (To cancel: **Cancel transfer request** on that page. Requests expire after 7 days.)
6. The experience Overview now shows an **"Offer to own Dead End Job"** banner with a **View to accept** button (seen 2026-12-09). Click it (switching the account switcher to **Nightweaver Studio** if asked) and read **Transfer Details** again, click **Next**, type the name, click **Accept transfer**. Why two steps: the receiving Community must accept; Roblox treats them as two sides even though it is all Bao.
7. Wait a few minutes. Roblox hides the experience from the public and closes its servers during the move (harmless for us, it is private).
8. Check afterwards: experience now listed under **Nightweaver Studio > Creations > My Experiences**; Place ID still 71132916996452; Publish settings > Manage Audience is still **private** (do not release). If it somehow shows as public, switch it back to private.
9. Do not transfer it again for 30 days (Roblox rule), so make sure it is the right Community first.

What carries over / is lost (official page, partly silent):
- Kept: game ID, place ID, URL. Lost: credit card info on the experience is removed. Changes made while a transfer is pending are not carried over.
- Visits, favorites, badges, passes, DataStores, Team Create collaborators: **UNCONFIRMED** (docs do not say). Not a worry for us: none exist yet (solo, private, empty). Money history stays with the old owner (a Roblox staff reply, Oct 2026), not relevant yet.

## Path B (fallback): publish a fresh experience under the Community from Studio
1. In Studio open a copy of the place (or a new Baseplate; our code arrives through Rojo anyway).
2. **File > Publish to Roblox As...** (first publish of a new place may show **File > Publish to Roblox**).
3. In the window, find the **Creator** drop-down and choose **Nightweaver Studio** instead of your own name. Enter a placeholder name, genre, short description. Click Create/Save.
4. If Nightweaver Studio is not in the list: open Creator Hub > Nightweaver Studio > **Roles**, and give your own role (Owner should have it) the Creation permissions to **edit** and **publish** games, then restart Studio.
5. Result: a new experience with a **new place ID and universe ID**, private by default.
6. Old personal place: leave it private or **archive** it (Creator Hub > Creations > its tile menu > Archive). Roblox has no true delete; archived items can be restored. Official docs on archiving: **UNCONFIRMED** (only guide sites and DevForum). Known annoyance: archived experiences can still appear in Studio's publish list.

## Recommendation (short)
Path A. Same IDs, no orphan place, free, safe because nothing is live. Choose B only if the transfer button is missing or the transfer fails.

## Settings once it lives under the Community
Studio: open the place (see Rojo section), then **File > Experience Settings** (also called Game Settings). Creator Hub equivalent: Creations > the experience > its settings pages.
1. **Privacy: private.** Creator Hub > Creations > experience > **Publish Settings > Manage Audience > Manage access**. Leave **Public** off. Optionally on the **Playtest** tab turn on **Playtesters** so people with Edit/Playtest access can run the game. Click **Save Changes**. New experiences start private, so usually nothing to change; just confirm. Rule: do not release publicly (name "Dead End Job" must change first).
2. **Team Create ON.** In Studio click **Collaborate** at the right of the top bar (Home/mezzanine area) > turn on Team Create. There is no separate toggle in the settings. Why: lets teammates edit the same map live. To turn off later: Live Collaborators window > ... > Disable Team Create. Collaborating with others needs an age check (ID or face age estimation) for the owner so collaborators can join (see Teammates).
3. **Devices.** *Corrected 2026-12-09 from Bao's screen:* devices are **not** in Studio any more (Studio's Experience Settings > Additional Settings just links out). Go to Creator Hub > Dead End Job > **Advanced settings** > **Device type**: Desktop ON, Mobile ON, Tablet ON, Console ON, **VR OFF**, then **Save**. (Studio's Basic Info tab does have the **Team Create** and **Enable Drafts Mode** toggles.)

Optional, Bao decides (do not tick by default):
- **Allow HTTP Requests**: Experience Settings > **Security**. Only if the game must call outside web services. Not needed for the prototype.
- **Enable Studio Access to API Services**: Experience Settings > **Monetization** tab (older label location). Only needed to test DataStores in Studio. Docs warn: enable only if you trust all assets in the experience.
- **Drafts Mode**: File > Experience Settings > Enable Drafts Mode. Off by default, probably unnecessary since code is in Git.
- **Place Copying**: leave off to protect our work.
- Maturity questionnaire, description, icon: later, before launch.

## Teammates: joining and roles
Joining:
1. Teammate goes to the Community page (Bao sends the link, or searches "Nightweaver Studio") and clicks **Join** (needs a Roblox account). We use **Manual Approval**, so they wait as pending.
2. Bao: Creator Hub > account switcher > Nightweaver Studio > **Members** (via the account switcher menu) > approve the join request. Or Bao can add them directly with the add button (search username); they get a notification (**Invited** tab shows pending).
3. Optional safety: Community Settings > **Join Requirements** > **Verification Level** (None / Low / Medium / High). With Manual Approval, people must meet the level before they can ask to join. Existing members are not affected.

Giving edit rights:
1. Creator Hub > account switcher > Nightweaver Studio > account switcher again > **Roles**.
2. Create a role (creating roles is free, per the earlier report) named e.g. **Developer**. Open it, **Permissions** tab, Creation section: tick **Edit games and assets** and, for coders who publish, **Publish games**. Leave off Group Revenue, Payouts, Manage monetization, API keys and secrets unless needed. Save/apply.
3. Assign the role to the member in **Members** (role menu next to their name).
4. Per experience only the owner can grant extra Edit to a role: Creations > experience > Permissions/Collaborators.
5. Teammate opens Studio, then Creator Hub > account switcher > Nightweaver Studio > Creations > **My Experiences** > hover tile > **Edit in Studio**. Individual people added directly to a Community experience can only get Play, never Edit; Edit must come through a role.

Age / verification limits (docs, 2026-12-09):
- Collaborating needs an age check (ID or face age estimation) by the owner so collaborators can join.
- Under-13s usually need trusted-friend status or a linked parent's collaboration permission to collaborate with people over 18. A teammate who joins successfully keeps access until trust or permission is removed.
- Viewing in-game chat read-only requires being 18+. Some permissions require two-step verification (which ones: **UNCONFIRMED**).

## Rojo reconnect afterwards
1. Open the place in Studio from the Community (Edit in Studio). With Path A it is the same place ID, so the Rojo plugin should work as before.
2. In the repo terminal: `rojo serve` (Rokit pins 7.7.1).
3. In Studio: Rojo plugin > **Connect**.
4. `default.project.json` needs **no change**: it only maps ReplicatedStorage.Shared, ServerScriptService.Server and StarterPlayer.StarterPlayerScripts.Client and holds no place ID. With Path B the new place starts empty, so Rojo syncs everything in again; nothing is lost because code lives in Git. If Team Create is on, only ONE person should run Rojo into a given session at a time (team rule: nobody edits scripts in Studio).
5. Also check the Studio MCP connection still points at the right open place.

## Costs / can't-undo (Bao decides)
- **Robux cost:** none for the transfer or Path B. (The Community itself cost 100 Robux, already paid. Renaming it costs 100 Robux, max once per 90 days.)
- **Hard to undo:** the transfer to a Community. Roblox has no transfer back to a personal account (staff, Feb 2026: not possible, no plans). You must also wait 30 days before transferring the same experience again, e.g. to another Community. For us this is fine: we want it in the Community permanently. Re-check the Community name first.
- Path B: creates a second experience that can only be archived, not deleted.
- Releasing to public later: needs a new, IP-safe name (not "Dead End Job") and the content maturity questionnaire.
- Ownership transfer interrupts the experience (closes servers, hides from public). Harmless while private.

## UNCONFIRMED
- Whether visits, favorites, badges, passes, DataStores and Team Create collaborators survive the transfer (docs silent; none exist for us).
- Official Studio click path for choosing the Community as creator (Path B); only DevForum users describe it.
- Exact current label and tab of the device checkboxes and which two-step-verification permissions apply.
- Official archive/restore instructions.
- Recent DevForum reports (2025-2026) of the Community not showing in Studio's creator list for roles given Edit through Creator Hub; status not verified.
- The Community roles page is rendered in docs with blank labels in places, so button names above ("Edit games and assets", "Publish games") are from the docs' descriptions, not screenshots. Bao should compare with the screen and tell us.

## Sources (all checked 2026-12-09)
- Game ownership transfer (official, updated 2026-12-09): https://create.roblox.com/docs/en-us/projects/game-ownership-transfer.md
- Transfer Experiences to Groups announcement, 2024-12-09 (free, reimbursed): https://devforum.roblox.com/t/beta-transfer-experiences-to-groups-track-group-activity/3299360
- Transfer to user not possible, 2026-02-04: https://devforum.roblox.com/t/feedback-on-experience-ownership-transfer/4316500
- Transaction history stays with previous owner, 2026-10-08: https://devforum.roblox.com/t/ten-years-of-transaction-history-vanished-after-converting-game-to-group/4921141
- Groups (teams), roles, permissions, members: https://create.roblox.com/docs/en-us/projects/groups.md
- Team Create / collaboration (age rules, group edit): https://create.roblox.com/docs/en-us/projects/collaboration.md
- Publish games and places, default privacy, Manage Audience: https://create.roblox.com/docs/production/publishing/publish-games-and-places.md
- Experience/Game settings categories: https://create.roblox.com/docs/studio/game-settings
- HTTP requests (File > Experience Settings > Security): https://create.roblox.com/docs/cloud-services/http-service
- Community verification level, 2025-08-06: https://devforum.roblox.com/t/introducing-verification-level-for-communities/3864580
- Creator-dropdown publish path (community posts, not official): https://devforum.roblox.com/t/cant-create-a-game-for-a-group/1691814 and https://devforum.roblox.com/t/cannot-create-save-as-publish-as-new-experience/3979030
- Archive notes (guide sites, low reliability): https://devforum.roblox.com/t/archived-experiences-arent-being-hidden-in-some-areas/1913122
