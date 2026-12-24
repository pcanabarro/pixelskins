# PixelSkins

A self-hosted skins site for CS2 servers, and the server plugin that puts those skins in the game.
Players sign in with Steam, pick knives, gloves and skins, and type `!ws` in game.

<p align="center"><img src="docs/inventory.png" alt="PixelSkins inventory: weapon categories, a strip of other players to copy skins from, and the equipped knife, gloves and skins" width="900"></p>

Live at <https://skin.pcanabarro.com>. Based on
[Inventory Simulator](https://github.com/ianlucas/cs2-inventory-simulator) and its
[CounterStrikeSharp plugin](https://github.com/ianlucas/cs2-css-inventory-simulator), by Ian Lucas (MIT).

## How it works

1. **Sign in with Steam**, with the account you play CS2 with.
2. **Equip what you like:** knives, gloves and weapon skins, for CT, T or both sides. Doppler knives show their phase
   (Ruby, Sapphire, Phase 1 to 4...) in the picker.
3. **Type `!ws` in game.** The server loads what you picked.

Saw a skin you liked on a friend? Open their inventory from the strip at the top, click the item and choose
**Copy to my inventory**.

<p align="center"><img src="docs/copy-skin.png" alt="Another player's inventory with the item menu open and the Copy to my inventory option" width="900"></p>

It works on the phone too:

<p align="center"><img src="docs/phone.png" alt="PixelSkins on a phone" width="300"></p>

## What is in this repository

| Folder | What it is |
|---|---|
| [`site/`](site/README.md) | The website and its database, in Docker. Runs on Vercel, or on your server with optional HTTPS through Cloudflare Tunnel |
| [`plugin/`](plugin/README.md) | The CounterStrikeSharp plugin (.NET 10) |

**Just want the plugin?** Get the zip from [Releases](https://github.com/pcanabarro/pixelskins/releases/latest) and follow the
[install steps](plugin/README.md#install-on-your-server).

The two work on their own: any CS2 server with CounterStrikeSharp can use the plugin, with `invsim_url` pointing to a site.
[PixelLan](https://github.com/pcanabarro/cs2-lan-server-with-skins) ships the plugin with its app.

## License

MIT. See [LICENSE](LICENSE) and [plugin/License.txt](plugin/License.txt).
