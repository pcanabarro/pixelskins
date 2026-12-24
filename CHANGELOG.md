# Release notes

## 1.0.4

**Site**
- **Admin:** "Hide" on `/admin` takes a player out of the "Copy skins from" strip, and "Show" puts them back. Their profile link still works. (#3)
- **Craft:** the skin picker shows the Doppler phase (Ruby, Sapphire, Black Pearl, Emerald, Phase 1 to 4) as an orange line under the skin name. (#4)
- **Craft:** long skin names slide on hover in the skin picker, so they can be read in full.
- **Inventory:** an empty category shows only a centered "Add Skin" button. Categories with items keep the "+" card after the last item. (#5)
- **Craft & equip:** items that only go on one side (CT or T) are equipped right away, without asking for a side. (#6)
- **Phone:** the side menu opens over the category bar instead of overlapping it. (#7)
- **Sound:** the volume slider starts at 30% for new users.

**Plugin**
- The default site is now <https://skin.pcanabarro.com>. On a server that already has `cfg/PixelSkins/config.cfg`, change
  `invsim_url` there.

## 1.0.3

- **Craft:** redesigned add and craft flow, Craft & equip with a choice of side, and search that ignores accents and also finds English names.
- **Admin:** edit a player's skins from `/admin`, and open their Steam profile.
- **Inventory:** the add card is back after the player's last item.
- **Menus:** English and Brazilian Portuguese come first in the language lists, and the footer links to this repository.
- **Plugin:** only the version number changes (1.0.2 to 1.0.3).
