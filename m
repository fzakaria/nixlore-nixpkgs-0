From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glaze: disable SSL support by default, drop stale interop option
Date: Wed, 15 Jul 2026 22:08:20 +0000
Message-ID: <542366.c4985750513@nixpkgs.nixlore.dev>
In-Reply-To: <542366@nixpkgs.nixlore.dev>
References: <542366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542366#issuecomment-4985750513
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542366`
Commit: [`bb7c3a03662a07ad7955d015fce5e19b6fb0c301`](https://github.com/NixOS/nixpkgs/commit/bb7c3a03662a07ad7955d015fce5e19b6fb0c301) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb7c3a03662a07ad7955d015fce5e19b6fb0c301..pull/542366/head))
Merge: [`f28e38c608a40a9e8274d4a1e7a443a45407af3a`](https://github.com/NixOS/nixpkgs/commit/f28e38c608a40a9e8274d4a1e7a443a45407af3a)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/29451201516/attempts/1

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 22 packages built:

- contour
- glaze
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprpanel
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

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 22 packages built:

- contour
- glaze
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprpanel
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

  :white_check_mark: 2 packages built:

- glaze
- termbench-pro
