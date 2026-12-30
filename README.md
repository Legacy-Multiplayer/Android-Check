# Android Check

Know which players are on mobile and which are on PC, so you can show each one the right buttons and menus.

```lua
local Mobile = require("Mobile")

if Mobile.isPlayerMobile(playerId) then
    -- phone
else
    -- PC
end
```

## Install

With LMP:

```text
lmp install Legacy-Multiplayer/Android-Check:v1.0.0
```

Or by hand, copy these two files into your server folder:

```text
server/
    includes/
        Mobile.lua
    assets/
        web/
            mobile-check.html
```

Then add `local Mobile = require("Mobile")` at the top of your main script. That's all.

It needs the Interface, Player, NPC and Timers addons, which come with the server.

## Example

Type `/device` in the chat to see what you are playing on:

```lua
local Mobile = require("Mobile")

registerCommand("device", function(playerId)
    if Mobile.isPlayerMobile(playerId) then
        sendMessage(playerId, 0xFFFFFFFF, "You are on a phone.")
    else
        sendMessage(playerId, 0xFFFFFFFF, "You are on a PC.")
    end
end)
```

## The function

`Mobile.isPlayerMobile(playerId)`

| Returns | Meaning |
| --- | --- |
| `true` | The player is on a phone. |
| `false` | The player is on a PC. |
| `nil` | Not known yet. The answer comes shortly after the player joins. |

`nil` counts as "no" in an `if`, so a phone player can look like a PC player right after joining.
Check when you need the answer, such as in a command or when opening a menu, not in `onPlayerConnect`.

## How it works

When a player joins, the include opens a tiny web page on their side. The page looks at which
device it is running on, tells the server, and is closed again. If no answer comes, it asks again every 10 seconds.

## Good to know

- A player with a modified game can lie about their device. Use this for buttons and layouts, not for
  bans or rewards.
- It uses web view ID `64000`. Don't use that ID for your own pages.

## License

[MIT](LICENSE)
