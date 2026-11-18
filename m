From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: do not use makeFlagsArray
Date: Wed, 18 Nov 2026 23:04:31 +0000
Message-ID: <590035.c6994229143@nixpkgs.nixlore.dev>
In-Reply-To: <590035@nixpkgs.nixlore.dev>
References: <590035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590035#issuecomment-6994229143
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 590035`
Commit: [`43de034054e018f6c13e901a8d83a7582a31a078`](https://github.com/NixOS/nixpkgs/commit/43de034054e018f6c13e901a8d83a7582a31a078) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43de034054e018f6c13e901a8d83a7582a31a078..pull/590035/head))
Merge: [`9e26e2d6f6a279a03c9a3794305f5b8b5a09b18c`](https://github.com/NixOS/nixpkgs/commit/9e26e2d6f6a279a03c9a3794305f5b8b5a09b18c)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/44387565438/attempts/1

---
### `x86_64-linux`
:x: 5 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
:white_check_mark: 44 packages built:

- backintime (backintime-qt)
- dmensamenu
- dmenu
- dmenu-bluetooth
- emojipick
- connman_dmenu
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- j4-dmenu-desktop
- keepmenu
- git-credential-manager
- pass
- pass-wayland
- passExtensions.pass-audit
- caelestia-shell
- passff-host
- passExtensions.pass-import
- python313Packages.dmenu-python
- nwg-panel
- python314Packages.bundlewrap-pass
- python314Packages.dmenu-python
- python314Packages.keyring-pass
- python313Packages.keyring-pass
- qtpass
- python313Packages.bundlewrap-pass
- tessen
- tmuxPlugins.pass
- uwsm
- wofi-pass
- surf
- surf-display
- ytfzf

---
### `aarch64-linux`
:x: 5 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
:white_check_mark: 44 packages built:

- backintime (backintime-qt)
- dmensamenu
- dmenu
- dmenu-bluetooth
- emojipick
- connman_dmenu
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- j4-dmenu-desktop
- git-credential-manager
- keepmenu
- pass
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-import
- passff-host
- nwg-panel
- python313Packages.dmenu-python
- python313Packages.bundlewrap-pass
- python314Packages.bundlewrap-pass
- python314Packages.dmenu-python
- python314Packages.keyring-pass
- qtpass
- caelestia-shell
- python313Packages.keyring-pass
- tessen
- tmuxPlugins.pass
- uwsm
- wofi-pass
- surf
- surf-display
- ytfzf

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- dmensamenu
- dmenu
- python313Packages.dmenu-python
- python314Packages.dmenu-python
- ytfzf
