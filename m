From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: use packaged udis86, udis86: update
Date: Sat, 15 Aug 2026 22:07:19 +0000
Message-ID: <542362.c5304456347@nixpkgs.nixlore.dev>
In-Reply-To: <542362@nixpkgs.nixlore.dev>
References: <542362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542362#issuecomment-5304456347
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 542362`
Commit: [`053ca3ef7ae333fbca67504b03e9d71eaaaa4c96`](https://github.com/NixOS/nixpkgs/commit/053ca3ef7ae333fbca67504b03e9d71eaaaa4c96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/053ca3ef7ae333fbca67504b03e9d71eaaaa4c96..pull/542362/head))
Merge: [`7092ef088417b7f59b5ab6298d4a3910cad9eda5`](https://github.com/NixOS/nixpkgs/commit/7092ef088417b7f59b5ab6298d4a3910cad9eda5)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/31909248001/attempts/1

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 23 packages built:

- factor-lang (factor-lang-0_101, factorPackages-0_101.factor-lang, factorPackages.factor-lang)
- factor-lang-0_100 (factorPackages-0_100.factor-lang)
- factor-lang-0_99 (factorPackages-0_99.factor-lang)
- factorPackages-0_100.factor-no-gui
- factorPackages.factor-no-gui (factorPackages-0_101.factor-no-gui)
- factorPackages-0_99.factor-no-gui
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
- nwg-panel
- udis86
- xdg-desktop-portal-hyprland

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 17 packages built:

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
- nwg-panel
- udis86
- xdg-desktop-portal-hyprland

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- udis86
