From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glaze: disable SSL support by default, drop stale interop option
Date: Sat, 15 Aug 2026 22:31:24 +0000
Message-ID: <542366.c5304540735@nixpkgs.nixlore.dev>
In-Reply-To: <542366@nixpkgs.nixlore.dev>
References: <542366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542366#issuecomment-5304540735
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 542366`
Commit: [`2c93b0ebf8d61870f5c3d6ccc65a3b90b4f5c9eb`](https://github.com/NixOS/nixpkgs/commit/2c93b0ebf8d61870f5c3d6ccc65a3b90b4f5c9eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c93b0ebf8d61870f5c3d6ccc65a3b90b4f5c9eb..pull/542366/head))
Merge: [`fea37aa2e2ac4c5ca248d5450d30f00194f2ffb4`](https://github.com/NixOS/nixpkgs/commit/fea37aa2e2ac4c5ca248d5450d30f00194f2ffb4)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/31909632270/attempts/1

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 21 packages built:

- contour
- glaze
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- nwg-panel
- termbench-pro
- vicinae
- xdg-desktop-portal-hyprland

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 21 packages built:

- contour
- glaze
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- nwg-panel
- termbench-pro
- vicinae
- xdg-desktop-portal-hyprland

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- contour

  :white_check_mark: 3 packages built:

- glaze
- termbench-pro
- vicinae
