# PixelSkins

A self-hosted skins site for CS2 servers, and the server plugin that puts those skins in the game.
Players sign in with Steam, pick knives, gloves and skins, and type `!ws` in game.

Live at <https://skin.canabarro.me>. Based on
[Inventory Simulator](https://github.com/ianlucas/cs2-inventory-simulator) and its
[CounterStrikeSharp plugin](https://github.com/ianlucas/cs2-css-inventory-simulator), by Ian Lucas (MIT).

| Folder | What it is |
|---|---|
| [`site/`](site/README.md) | The website and its database, in Docker. Optional HTTPS through Cloudflare Tunnel |
| [`plugin/`](plugin/README.md) | The CounterStrikeSharp plugin (.NET 10) |

**Just want the plugin?** Get the zip from [Releases](https://github.com/pcanabarro/pixelskins/releases/latest) and follow the
[install steps](plugin/README.md#install-on-your-server).

The two work on their own: any CS2 server with CounterStrikeSharp can use the plugin, with `invsim_url` pointing to a site.
[PixelLan](https://github.com/pcanabarro/cs2-lan-server-with-skins) ships the plugin with its app.

## License

MIT. See [LICENSE](LICENSE) and [plugin/License.txt](plugin/License.txt).
