From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcur2png: fix build with gcc15
Date: Thu, 18 Dec 2025 11:34:39 +0000
Message-ID: <471944.c3669859433@nixpkgs.nixlore.dev>
In-Reply-To: <471944@nixpkgs.nixlore.dev>
References: <471944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471944#issuecomment-3669859433
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471944`
Commit: `8b0d7a31ad39a864692a6a55f6c6daa551917b6c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nwg-panel
- nwg-panel.dist

  :white_check_mark: 31 packages built:

- grimblast
- hdrop
- hyprcursor
- hyprcursor.dev
- hyprcursor.lib
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- nwg-look
- xcur2png
- xdg-desktop-portal-hyprland

---

`nwg-panel` failed on `i3`

Seems unrelated.
