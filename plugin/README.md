# PixelSkins plugin

CounterStrikeSharp plugin that gives players the skins they picked on the PixelSkins site ([`site/`](../site/README.md)).
It is [Inventory Simulator](https://github.com/ianlucas/cs2-css-inventory-simulator) **3.8.4** by Ian Lucas (MIT, `License.txt`)
with a few changes. PixelLan Host ships it and copies it to the server at every start (`app/src/core/skinsPlugin.ts` in the PixelLan repository).

Files keep their upstream names and the settings keep the `invsim_` prefix, so a new upstream release is easy to merge.

What we changed (marked `PixelSkins` in the code):

- name (`PixelSkins.dll`), default site and `{Authority}` in `invsim_ws_url_print_format` (shows the port);
- chat: green messages in `lang/en.json`, a hint for players who join, one line for `!ws` instead of two;
- StatTrak and sprays count without an API key on any site.

## Install on your server

You need a CS2 dedicated server with [MetaMod:Source](https://www.sourcemm.net/downloads.php?branch=dev) 2.0 and
[CounterStrikeSharp](https://github.com/roflmuffin/CounterStrikeSharp/releases) 1.0.381 or newer (*with runtime*).

1. Download `PixelSkins-<version>.zip` from [Releases](https://github.com/pcanabarro/pixelskins/releases/latest) and extract
   it into `game/csgo`.
2. In `addons/counterstrikesharp/configs/core.json`, set `"FollowCS2ServerGuidelines": false`. With `true`,
   CounterStrikeSharp blocks skins. The file appears after the first start with CounterStrikeSharp.
3. Add this line at the end of `cfg/server.cfg`: `exec PixelSkins/config.cfg`
4. Remove other skin plugins (Inventory Simulator, WeaponPaints) and restart the server.

Check it with `css_plugins list` in the server console. Players sign in at the site, equip their skins and type `!ws` in game.

The plugin uses <https://skin.pcanabarro.com>. To use [your own site](../site/README.md), change `invsim_url` in
`cfg/PixelSkins/config.cfg`. When updating, keep your copy of that file: the zip has the default one.

> **Warning:** Valve's [server guidelines](https://blog.counter-strike.net/index.php/server_guidelines/) do not allow plugins
> that give players skins they do not own, and the server's login token (GSLT) can be banned for it. Made for LAN parties and
> private games. Use it at your own risk.

## After a CS2 update

If skins stop working, upstream usually publishes new signatures: compare its `gamedata/` and `source/` with the release named
above, bring the changes here, raise `Version` in `PixelSkins.csproj`, update this file and release the app.

Build (SDK .NET 10): `dotnet publish -c Release -o bin/publish`. Release zip: `./package.sh`
