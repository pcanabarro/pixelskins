# PixelSkins

The skins site for PixelLan servers: [Inventory Simulator](https://github.com/ianlucas/cs2-inventory-simulator)
by Ian Lucas (MIT), self-hosted with our name, logo and look. It is not a fork: Docker builds a pinned upstream release plus

- `theme/theme.css`: colors, font and layout, appended to the upstream stylesheet;
- `patches/`: small source changes (weapon categories, the Skin Change button, the logo as "show everything", default
  items hidden by default once there is something in the inventory, an empty category showing only the "Add Skin" button,
  the admin page, copying from a profile, the Doppler phase in the skin picker, "Craft & equip" equipping one-side items
  without asking for a side, and the phone menu opening over the category bar);
- `rules.sql` and `brand/`: name, logo and site settings, written to the database.

## Run it locally

1. Copy `.env.example` to `.env` and fill in both secrets and the Steam API key.
2. In this folder: `docker compose up -d --build`
3. Open <http://localhost:3100>. Signing in only works on this PC, because cookies need HTTPS on any other address.

After changing `theme/` or `patches/`: `docker compose up -d --build`.
After changing `.env`, `rules.sql` or `brand/`: `docker compose up -d --force-recreate`.
To stop: `docker compose down`. Adding `-v` also deletes every inventory.

## Use it on the CS2 server

The PixelSkins plugin ([`plugin/`](../plugin/README.md), installed by PixelLan Host) reads the site from `invsim_url` in
`cfg/PixelSkins/config.cfg`. On a server that already has the file, change `game/csgo/cfg/PixelSkins/config.cfg` instead:
the app never overwrites it.

## Publish it with Cloudflare Tunnel

No open ports on the router. Create a tunnel in the Cloudflare dashboard with a route to `http://web:3000`, then set
`CLOUDFLARE_TUNNEL_TOKEN`, `COMPOSE_PROFILES=tunnel` and `PUBLIC_URL` (the `https://` address) in `.env` and run
`docker compose up -d`.

## Admin page and copying skins

`/admin` lists every player, with links to their inventory and Steam profile and a button to edit their skins. It needs `ADMIN_PASSWORD` in `.env` and answers 404 without it.
On someone else's profile link (`/profiles/<steam id>`), click an item and choose "Copy to my inventory".
Players who are signed in also see a strip of the other players above their inventory, linking to those profiles.
On `/admin`, "Hide" takes a player out of that strip ("Copy skins from"); "Show" puts them back. Their profile link still works.

## Backup

`./backup.sh` saves the database to `backup/` and keeps 14 days. Run it daily from cron or a systemd timer.

## Update

Change `UPSTREAM_VERSION` in `.env`, then `docker compose up -d --build`. The build stops if a patch no longer fits; check
the look too, because the theme depends on upstream class names. Back up first:
`docker compose exec -T db pg_dump -U pixelskins pixelskins > backup.sql`
