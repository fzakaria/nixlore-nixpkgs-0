From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sat, 13 Dec 2025 17:06:22 +0000
Message-ID: <470251.c3649626953@nixpkgs.nixlore.dev>
In-Reply-To: <470251@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#issuecomment-3649626953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470251`
Commit: `eff564e63365bef317e688c6b86adb6c4db496ec`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.vectorcode-nvim

  :white_check_mark: 12 packages built:

- luarocks-packages-updater
- luarocks-packages-updater.dist
- python312Packages.nixpkgs-plugin-update
- python312Packages.nixpkgs-plugin-update.dist
- python313Packages.nixpkgs-plugin-update
- python313Packages.nixpkgs-plugin-update.dist
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
- vimPlugins.avante-nvim
- vimPlugins.vim2nix
- vimPluginsUpdater
- vimacs

---
### `aarch64-linux`

  :white_check_mark: 25 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luarocks-packages-updater
- luarocks-packages-updater.dist
- python312Packages.nixpkgs-plugin-update
- python312Packages.nixpkgs-plugin-update.dist
- python313Packages.nixpkgs-plugin-update
- python313Packages.nixpkgs-plugin-update.dist
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
- vimPlugins.avante-nvim
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.vim2nix
- vimPluginsUpdater
- vimacs

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimacs

  :white_check_mark: 24 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luarocks-packages-updater
- luarocks-packages-updater.dist
- python312Packages.nixpkgs-plugin-update
- python312Packages.nixpkgs-plugin-update.dist
- python313Packages.nixpkgs-plugin-update
- python313Packages.nixpkgs-plugin-update.dist
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
- vimPlugins.avante-nvim
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.vim2nix
- vimPluginsUpdater

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimacs

  :white_check_mark: 24 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luarocks-packages-updater
- luarocks-packages-updater.dist
- python312Packages.nixpkgs-plugin-update
- python312Packages.nixpkgs-plugin-update.dist
- python313Packages.nixpkgs-plugin-update
- python313Packages.nixpkgs-plugin-update.dist
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
- vimPlugins.avante-nvim
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.vim2nix
- vimPluginsUpdater
