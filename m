From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-07-24
Date: Fri, 25 Jul 2025 08:24:31 +0000
Message-ID: <428161.c3116877504@nixpkgs.nixlore.dev>
In-Reply-To: <428161@nixpkgs.nixlore.dev>
References: <428161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428161#issuecomment-3116877504
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428161`
Commit: `e6512d3b0ea1c08c7819d18659355116c096d606`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- lua51Packages.fzf-lua
- lua51Packages.neotest
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- lua53Packages.fzf-lua
- lua53Packages.neotest
- lua54Packages.fzf-lua
- luajitPackages.fzf-lua
- mudlet
- olympus
- olympus-unwrapped
- rehex
- sile
- sile.dev
- sile.doc
- sile.man
- vimPlugins.fzf-lua
- vimPlugins.neotest
- vimPlugins.rustaceanvim
- vimPlugins.vectorcode-nvim

  :white_check_mark: 178 packages built:

- lua51Packages.argparse
- lua51Packages.busted
- lua51Packages.cyan
- lua51Packages.fzy
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.llscheck
- lua51Packages.luacheck
- lua51Packages.lualine-nvim
- lua51Packages.luaprompt
- lua51Packages.luarocks
- lua51Packages.luarocksCheckHook
- lua51Packages.luasystem
- lua51Packages.luautf8
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.moonscript
- lua51Packages.neorg
- lua51Packages.nfd
- lua51Packages.nvim-nio
- lua51Packages.papis-nvim
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.sqlite
- lua51Packages.teal-language-server
- lua51Packages.tiktoken_core
- lua51Packages.tl
- lua51Packages.vusted
- luaPackages.argparse (lua52Packages.argparse)
- luaPackages.busted (lua52Packages.busted)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fzy (lua52Packages.fzy)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.llscheck (lua52Packages.llscheck)
- luaPackages.luacheck (lua52Packages.luacheck)
- luaPackages.luaprompt (lua52Packages.luaprompt)
- luarocks (luaPackages.luarocks)
- luaPackages.luarocksCheckHook (lua52Packages.luarocksCheckHook)
- luaPackages.luasystem (lua52Packages.luasystem)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.lz-n (lua52Packages.lz-n)
- luaPackages.lzn-auto-require (lua52Packages.lzn-auto-require)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.sqlite (lua52Packages.sqlite)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.tl (lua52Packages.tl)
- luaPackages.vusted (lua52Packages.vusted)
- lua53Packages.argparse
- lua53Packages.busted
- lua53Packages.cyan
- lua53Packages.fzy
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.llscheck
- lua53Packages.luacheck
- lua53Packages.luaprompt
- lua53Packages.luarocks
- lua53Packages.luarocksCheckHook
- lua53Packages.luasystem
- lua53Packages.luautf8
- lua53Packages.lz-n
- lua53Packages.lzn-auto-require
- lua53Packages.moonscript
- lua53Packages.papis-nvim
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.sofa
- lua53Packages.sqlite
- lua53Packages.teal-language-server
- lua53Packages.tiktoken_core
- lua53Packages.tl
- lua53Packages.vusted
- lua54Packages.argparse
- lua54Packages.busted
- lua54Packages.cyan
- lua54Packages.fzy
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.llscheck
- lua54Packages.luacheck
- lua54Packages.luaprompt
- lua54Packages.luarocks
- lua54Packages.luarocksCheckHook
- lua54Packages.luasystem
- lua54Packages.luautf8
- lua54Packages.lz-n
- lua54Packages.lzn-auto-require
- lua54Packages.moonscript
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tiktoken_core
- lua54Packages.tl
- lua54Packages.vusted
- luajitPackages.argparse
- luajitPackages.busted
- luajitPackages.cyan
- luajitPackages.fzy
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.llscheck
- luajitPackages.luacheck
- luajitPackages.lualine-nvim
- luajitPackages.luaprompt
- luajitPackages.luarocks
- luajitPackages.luarocksCheckHook
- luajitPackages.luasystem
- luajitPackages.luautf8
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.moonscript
- luajitPackages.neorg
- luajitPackages.neotest
- luajitPackages.nfd
- luajitPackages.nvim-nio
- luajitPackages.papis-nvim
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.sqlite
- luajitPackages.teal-language-server
- luajitPackages.tiktoken_core
- luajitPackages.tl
- luajitPackages.vusted
- mpvScripts.mpv-webm
- nelua
- nvimpager
- openrussian-cli
- path-of-building
- tests.writers.simple.luaNoLibs
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.nvim-nio
- vimPlugins.papis-nvim
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim

---
### `aarch64-linux`

  :x: 131 packages failed to build:

- lua51Packages.cyan
- lua51Packages.fzf-lua
- lua51Packages.fzy
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.llscheck
- lua51Packages.luacheck
- lua51Packages.lualine-nvim
- lua51Packages.luaprompt
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.moonscript
- lua51Packages.neorg
- lua51Packages.neotest
- lua51Packages.nvim-nio
- lua51Packages.papis-nvim
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.sqlite
- lua51Packages.teal-language-server
- lua51Packages.tiktoken_core
- lua51Packages.tl
- lua51Packages.vusted
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.llscheck (lua52Packages.llscheck)
- luaPackages.luacheck (lua52Packages.luacheck)
- luaPackages.luaprompt (lua52Packages.luaprompt)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.tl (lua52Packages.tl)
- luaPackages.vusted (lua52Packages.vusted)
- lua53Packages.cyan
- lua53Packages.llscheck
- lua53Packages.luacheck
- lua53Packages.luaprompt
- lua53Packages.moonscript
- lua53Packages.papis-nvim
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.sofa
- lua53Packages.teal-language-server
- lua53Packages.tiktoken_core
- lua53Packages.tl
- lua53Packages.vusted
- lua54Packages.argparse
- lua54Packages.cyan
- lua54Packages.fzf-lua
- lua54Packages.llscheck
- lua54Packages.luacheck
- lua54Packages.luaprompt
- lua54Packages.moonscript
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tiktoken_core
- lua54Packages.tl
- lua54Packages.vusted
- luajitPackages.argparse
- luajitPackages.cyan
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.llscheck
- luajitPackages.luacheck
- luajitPackages.luaprompt
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.moonscript
- luajitPackages.neorg
- luajitPackages.neotest
- luajitPackages.papis-nvim
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.sofa
- luajitPackages.teal-language-server
- luajitPackages.tiktoken_core
- luajitPackages.tl
- luajitPackages.vusted
- mpvScripts.mpv-webm
- mudlet
- nelua
- nvimpager
- path-of-building
- rehex
- sile
- sile.dev
- sile.doc
- sile.man
- tests.writers.simple.luaNoLibs
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neotest
- vimPlugins.nvim-nio
- vimPlugins.papis-nvim
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

  :white_check_mark: 63 packages built:

- lua51Packages.argparse
- lua51Packages.busted
- lua51Packages.luarocks
- lua51Packages.luarocksCheckHook
- lua51Packages.luasystem
- lua51Packages.luautf8
- lua51Packages.nfd
- luaPackages.argparse (lua52Packages.argparse)
- luaPackages.busted (lua52Packages.busted)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.fzy (lua52Packages.fzy)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luarocks (luaPackages.luarocks)
- luaPackages.luarocksCheckHook (lua52Packages.luarocksCheckHook)
- luaPackages.luasystem (lua52Packages.luasystem)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.lz-n (lua52Packages.lz-n)
- luaPackages.lzn-auto-require (lua52Packages.lzn-auto-require)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.sqlite (lua52Packages.sqlite)
- lua53Packages.argparse
- lua53Packages.busted
- lua53Packages.fzf-lua
- lua53Packages.fzy
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.luarocks
- lua53Packages.luarocksCheckHook
- lua53Packages.luasystem
- lua53Packages.luautf8
- lua53Packages.lz-n
- lua53Packages.lzn-auto-require
- lua53Packages.neotest
- lua53Packages.rustaceanvim
- lua53Packages.sqlite
- lua54Packages.busted
- lua54Packages.fzy
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.luarocks
- lua54Packages.luarocksCheckHook
- lua54Packages.luasystem
- lua54Packages.luautf8
- lua54Packages.lz-n
- lua54Packages.lzn-auto-require
- lua54Packages.rustaceanvim
- luajitPackages.busted
- luajitPackages.fzy
- luajitPackages.haskell-tools-nvim
- luajitPackages.lualine-nvim
- luajitPackages.luarocks
- luajitPackages.luarocksCheckHook
- luajitPackages.luasystem
- luajitPackages.luautf8
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.nfd
- luajitPackages.nvim-nio
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sqlite
- openrussian-cli

---
### `x86_64-darwin`

  :x: 188 packages failed to build:

- lua51Packages.argparse
- lua51Packages.busted
- lua51Packages.cyan
- lua51Packages.fzf-lua
- lua51Packages.fzy
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.llscheck
- lua51Packages.luacheck
- lua51Packages.lualine-nvim
- lua51Packages.luaprompt
- lua51Packages.luarocks
- lua51Packages.luarocksCheckHook
- lua51Packages.luasystem
- lua51Packages.luautf8
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.moonscript
- lua51Packages.neorg
- lua51Packages.neotest
- lua51Packages.nfd
- lua51Packages.nvim-nio
- lua51Packages.papis-nvim
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.teal-language-server
- lua51Packages.tiktoken_core
- lua51Packages.tl
- lua51Packages.vusted
- luaPackages.argparse (lua52Packages.argparse)
- luaPackages.busted (lua52Packages.busted)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.fzy (lua52Packages.fzy)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.llscheck (lua52Packages.llscheck)
- luaPackages.luacheck (lua52Packages.luacheck)
- luaPackages.luaprompt (lua52Packages.luaprompt)
- luarocks (luaPackages.luarocks)
- luaPackages.luarocksCheckHook (lua52Packages.luarocksCheckHook)
- luaPackages.luasystem (lua52Packages.luasystem)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.lz-n (lua52Packages.lz-n)
- luaPackages.lzn-auto-require (lua52Packages.lzn-auto-require)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.tl (lua52Packages.tl)
- luaPackages.vusted (lua52Packages.vusted)
- lua53Packages.argparse
- lua53Packages.busted
- lua53Packages.cyan
- lua53Packages.fzf-lua
- lua53Packages.fzy
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.llscheck
- lua53Packages.luacheck
- lua53Packages.luaprompt
- lua53Packages.luarocks
- lua53Packages.luarocksCheckHook
- lua53Packages.luasystem
- lua53Packages.luautf8
- lua53Packages.lz-n
- lua53Packages.lzn-auto-require
- lua53Packages.moonscript
- lua53Packages.neotest
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.sofa
- lua53Packages.teal-language-server
- lua53Packages.tiktoken_core
- lua53Packages.tl
- lua53Packages.vusted
- lua54Packages.argparse
- lua54Packages.busted
- lua54Packages.cyan
- lua54Packages.fzf-lua
- lua54Packages.fzy
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.llscheck
- lua54Packages.luacheck
- lua54Packages.luaprompt
- lua54Packages.luarocks
- lua54Packages.luarocksCheckHook
- lua54Packages.luasystem
- lua54Packages.luautf8
- lua54Packages.lz-n
- lua54Packages.lzn-auto-require
- lua54Packages.moonscript
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tiktoken_core
- lua54Packages.tl
- lua54Packages.vusted
- luajitPackages.argparse
- luajitPackages.busted
- luajitPackages.cyan
- luajitPackages.fzf-lua
- luajitPackages.fzy
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.llscheck
- luajitPackages.luacheck
- luajitPackages.lualine-nvim
- luajitPackages.luaprompt
- luajitPackages.luarocks
- luajitPackages.luarocksCheckHook
- luajitPackages.luasystem
- luajitPackages.luautf8
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.moonscript
- luajitPackages.neorg
- luajitPackages.neotest
- luajitPackages.nfd
- luajitPackages.nvim-nio
- luajitPackages.papis-nvim
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.teal-language-server
- luajitPackages.tiktoken_core
- luajitPackages.tl
- luajitPackages.vusted
- mpvScripts.mpv-webm
- mudlet
- nelua
- nvimpager
- openrussian-cli
- rehex
- sile
- sile.dev
- sile.doc
- sile.man
- tests.writers.simple.luaNoLibs
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neotest
- vimPlugins.nvim-nio
- vimPlugins.papis-nvim
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim
- vimPlugins.vectorcode-nvim

---
### `aarch64-darwin`

  :x: 188 packages failed to build:

- lua51Packages.argparse
- lua51Packages.busted
- lua51Packages.cyan
- lua51Packages.fzf-lua
- lua51Packages.fzy
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.llscheck
- lua51Packages.luacheck
- lua51Packages.lualine-nvim
- lua51Packages.luaprompt
- lua51Packages.luarocks
- lua51Packages.luarocksCheckHook
- lua51Packages.luasystem
- lua51Packages.luautf8
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.moonscript
- lua51Packages.neorg
- lua51Packages.neotest
- lua51Packages.nfd
- lua51Packages.nvim-nio
- lua51Packages.papis-nvim
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.teal-language-server
- lua51Packages.tiktoken_core
- lua51Packages.tl
- lua51Packages.vusted
- luaPackages.argparse (lua52Packages.argparse)
- luaPackages.busted (lua52Packages.busted)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.fzy (lua52Packages.fzy)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.llscheck (lua52Packages.llscheck)
- luaPackages.luacheck (lua52Packages.luacheck)
- luaPackages.luaprompt (lua52Packages.luaprompt)
- luarocks (luaPackages.luarocks)
- luaPackages.luarocksCheckHook (lua52Packages.luarocksCheckHook)
- luaPackages.luasystem (lua52Packages.luasystem)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.lz-n (lua52Packages.lz-n)
- luaPackages.lzn-auto-require (lua52Packages.lzn-auto-require)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.tl (lua52Packages.tl)
- luaPackages.vusted (lua52Packages.vusted)
- lua53Packages.argparse
- lua53Packages.busted
- lua53Packages.cyan
- lua53Packages.fzf-lua
- lua53Packages.fzy
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.llscheck
- lua53Packages.luacheck
- lua53Packages.luaprompt
- lua53Packages.luarocks
- lua53Packages.luarocksCheckHook
- lua53Packages.luasystem
- lua53Packages.luautf8
- lua53Packages.lz-n
- lua53Packages.lzn-auto-require
- lua53Packages.moonscript
- lua53Packages.neotest
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.sofa
- lua53Packages.teal-language-server
- lua53Packages.tiktoken_core
- lua53Packages.tl
- lua53Packages.vusted
- lua54Packages.argparse
- lua54Packages.busted
- lua54Packages.cyan
- lua54Packages.fzf-lua
- lua54Packages.fzy
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.llscheck
- lua54Packages.luacheck
- lua54Packages.luaprompt
- lua54Packages.luarocks
- lua54Packages.luarocksCheckHook
- lua54Packages.luasystem
- lua54Packages.luautf8
- lua54Packages.lz-n
- lua54Packages.lzn-auto-require
- lua54Packages.moonscript
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tiktoken_core
- lua54Packages.tl
- lua54Packages.vusted
- luajitPackages.argparse
- luajitPackages.busted
- luajitPackages.cyan
- luajitPackages.fzf-lua
- luajitPackages.fzy
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.llscheck
- luajitPackages.luacheck
- luajitPackages.lualine-nvim
- luajitPackages.luaprompt
- luajitPackages.luarocks
- luajitPackages.luarocksCheckHook
- luajitPackages.luasystem
- luajitPackages.luautf8
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.moonscript
- luajitPackages.neorg
- luajitPackages.neotest
- luajitPackages.nfd
- luajitPackages.nvim-nio
- luajitPackages.papis-nvim
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.teal-language-server
- luajitPackages.tiktoken_core
- luajitPackages.tl
- luajitPackages.vusted
- mpvScripts.mpv-webm
- mudlet
- nelua
- nvimpager
- openrussian-cli
- rehex
- sile
- sile.dev
- sile.doc
- sile.man
- tests.writers.simple.luaNoLibs
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neotest
- vimPlugins.nvim-nio
- vimPlugins.papis-nvim
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

lua51Packages.fzf-lua
<pre>  16|~      │                                                 │
  17|~      │                                                 │
  18|~      │                                                 │
  19|~      │                                                 │
  20|~      │                                                 │
  21|~      │                                                 │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,39          All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/grep_spec.lua:29

make: *** [Makefile:15: test] Error 1</pre>

lua51Packages.neotest
<pre>========================================
Testing: 	/build/source/tests/unit/lib/xml_spec.lua
Success	||	When receiving valid XML it is parsed correctly

Success: 	1
Failed : 	0
Errors : 	0
========================================

========================================
Testing: 	/build/source/tests/unit/types/tree_spec.lua
Success	||	neotest tree parses lists
Success	||	neotest tree provides key access
Success	||	neotest tree iterates in order
Success	||	neotest tree iterates with predicate

Success: 	4
Failed : 	0
Errors : 	0
========================================	</pre>

luaPackages.fzf-lua
<pre>  16|~      │  lua/fzf-lua/_health.lua                        │
  17|~      │  lua/fzf-lua/actions.lua                        │
  18|~      │  lua/fzf-lua/class.lua                          │
  19|~      │  lua/fzf-lua/cmd.lua                            │
  20|~      │  lua/fzf-lua/cmp_src.lua                        │
  21|~      │  lua/fzf-lua/complete.lua                       │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/files_spec.lua:42

make: *** [Makefile:15: test] Error 1</pre>

luajitPackages.fzf-lua
<pre>  16|~      │  2                                              │
  17|~      │  3 Copyright (c) 2021 iBhagwan                  │
  18|~      │  4                                              │
  19|~      │  5 Permission is hereby granted, free of charge,│
  20|~      │  6 of this software and associated documentation│
  21|~      │  7 in the Software without restriction, includin│
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,3           All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/files_spec.lua:173

make: *** [Makefile:15: test] Error 1</pre>

rehex
<pre>  111 | BIT_OP(bit_bor, |=)
      | ^~~~~~
wxLua/modules/wxlua/bit.c: In function 'bit_bxor':
wxLua/modules/wxlua/bit.c:109:5: warning: this 'for' clause does not guard... [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmisleading-indentation-Wmisleading-indentation8;;]
  109 |     for (i = lua_gettop(L); i > 1; i--) b opr barg(L, i); BRET(b) }
      |     ^~~
wxLua/modules/wxlua/bit.c:112:1: note: in expansion of macro 'BIT_OP'
  112 | BIT_OP(bit_bxor, ^=)
      | ^~~~~~
wxLua/modules/wxlua/bit.c:101:18: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'for'
  101 | #define BRET(b)  lua_pushinteger(L, (lua_Integer)(SBits)(b)); return 1;
      |                  ^~~~~~~~~~~~~~~
wxLua/modules/wxlua/bit.c:109:59: note: in expansion of macro 'BRET'
  109 |     for (i = lua_gettop(L); i > 1; i--) b opr barg(L, i); BRET(b) }
      |                                                           ^~~~
wxLua/modules/wxlua/bit.c:112:1: note: in expansion of macro 'BIT_OP'
  112 | BIT_OP(bit_bxor, ^=)
      | ^~~~~~
gcc -Wall -g -O2 -DNDEBUG -std=c99   -I. -Iinclude/ -IwxLua/modules/ -IwxFreeChart/include/                       -DBUILD_HELP -I/nix/store/7ykh8nlpcl44kjnp11w2h5jy0kxmzjh4-botan-3.8.1-dev/include/botan-3 -I/nix/store/dryf2nxnm77nq9cmc61p24r736m8gcaj-capstone-5.0.6/include/capstone -I/nix/store/p8pdfpixdm4901znn991nri7nlfll441-jansson-2.14-dev/include -I/nix/store/2lyfxhfjz71p26xkq6mk8l7msr93pwyd-lua-5.3.6/include  -MT wxLua/modules/wxlua/lbitlib.release.o -MMD -MP -MF .d/wxLua/modules/wxlua/lbitlib.release.o.Td -c -o wxLua/modules/wxlua/lbitlib.release.o wxLua/modules/wxlua/lbitlib.c
g++ -Wall -g -O2 -DNDEBUG -std=c++20 -I. -Iinclude/ -IwxLua/modules/ -IwxFreeChart/include/ -DwxOVERRIDE=override  -DBUILD_HELP -I/nix/store/7ykh8nlpcl44kjnp11w2h5jy0kxmzjh4-botan-3.8.1-dev/include/botan-3 -I/nix/store/dryf2nxnm77nq9cmc61p24r736m8gcaj-capstone-5.0.6/include/capstone -I/nix/store/p8pdfpixdm4901znn991nri7nlfll441-jansson-2.14-dev/include -I/nix/store/2lyfxhfjz71p26xkq6mk8l7msr93pwyd-lua-5.3.6/include -I/nix/store/jccs3j27kgwiilyahyzy3jzyjfrav0h6-wxwidgets-3.2.8.1/lib/wx/include/gtk3-unicode-3.2 -I/nix/store/jccs3j27kgwiilyahyzy3jzyjfrav0h6-wxwidgets-3.2.8.1/include/wx-3.2 -D_FILE_OFFSET_BITS=64 -DWXUSINGDLL -D__WXGTK__ -pthread $(./tools/gtk-config --cflags)  -Wno-deprecated-declarations -MT wxLua/modules/wxlua/wxlbind.release.o -MMD -MP -MF .d/wxLua/modules/wxlua/wxlbind.release.o.Td -c -o wxLua/modules/wxlua/wxlbind.release.o wxLua/modules/wxlua/wxlbind.cpp</pre>

sile
<pre>checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking whether closedir returns void... no
checking for assert.h... yes
checking for float.h... yes
checking for limits.h... yes
checking for pwd.h... yes
checking for stdlib.h... (cached) yes
checking for sys/param.h... yes
checking for putenv... yes
checking for strcasecmp... yes
checking for strtol... yes
checking for strstr... yes
checking for getcwd... yes
checking for getwd... yes
checking for memcmp... yes
checking for memcpy... yes
checking for mkstemp... yes
checking for mktemp... yes
checking for strchr... </pre>

---

Error logs: `aarch64-linux`

lua51Packages.lze
<pre>https://cache.nixos.org/nar/0xd6n9m8cq5wpks835winy95h31iywyh7lgyf9f5vj4gkcx0ar38.nar.xz
https://cache.nixos.org/css4w80i33frlyrcyipf3f00dyp9bmz9.narinfo
https://nix-community.cachix.org/css4w80i33frlyrcyipf3f00dyp9bmz9.narinfo
https://temp-cache.nix-community.org/css4w80i33frlyrcyipf3f00dyp9bmz9.narinfo
structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/p9mg3iv0x6gkw8jjnzhv73l0ik97k4ss-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}</pre>

lua51Packages.sqlite
<pre>Success	||	sqlite.tbl :extend overwrite functions and fallback to t.db
Success	||	sqlite.tbl :extend create a new table
Success	||	sqlite.tbl :extend access function
Success	||	sqlite.tbl :extend custom function
Success	||	sqlite.tbl :auto_alter case: simple rename with idetnical number of keys
Success	||	sqlite.tbl :auto_alter case: simple rename with idetnical number of keys with a key turned to be required
Success	||	sqlite.tbl :auto_alter case: more than one rename with idetnical number of keys
Success	||	sqlite.tbl :auto_alter case: more than one rename with idetnical number of keys + default without required = true
Success	||	sqlite.tbl :auto_alter case: foreign key: transforms to foregin key
Success	||	sqlite.tbl :auto_alter case: foreign key: pass sqlite.org tests

Success: 	57
Failed : 	0
Errors : 	0
========================================
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}

sqlite v1.2.2-0 depends on luv (1.51.0-1 installed: success)</pre>

luaPackages.neotest
<pre>
Success: 	4
Failed : 	0
Errors : 	0
========================================

========================================
Testing: 	/build/source/tests/unit/lib/files/init_spec.lua
Success	||	files library parsing directory tree from files places files under the root
Success	||	files library parsing directory tree from files places files under the parent directory
Success	||	files library parsing directory tree from files parses directory and file with same name
Success	||	files library reading files reads data
Success	||	files library reading files reads lines
Success	||	files library reading files stream lines
Success	||	files library reading files stream lines after new data written

Success: 	7
Failed : 	0
Errors : 	0
========================================	</pre>

luajitPackages.fzf-lua
<pre>Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
for nvim_exec in nvim; do \
	printf "\n======\n\n" ; \
	$nvim_exec --version | head -n 1 && echo '' ; \
	$nvim_exec --headless --noplugin -u ./scripts/minimal_init.lua \
		-l ./scripts/make_cli.lua ; \
done

======

NVIM v0.11.3

Total number of cases: 100
Total number of groups: 13

tests/actions_spec.lua: o
tests/api_spec.lua: oooooooooooooooooooooo
tests/cache_spec.lua: ooooooooo
tests/devicons_spec.lua: oooooooo</pre>

luajitPackages.grug-far-nvim
<pre>@nix {"action":"setPhase","phase":"checkPhase"}
nvim --headless --noplugin -u ./scripts/minimal_init.lua -l ./scripts/test_cli.lua

**Warning**
nvim 0.11.0 recommended for running the tests. It's possible results might differ slightly from CI otherwise.
You can also run the tests with a different nvim with 'make test nvim_path=...'

Total number of cases: 135
Total number of groups: 17

tests/base/test_close.lua: o
tests/base/test_goto.lua: ooo
tests/base/test_history.lua: ooooo
tests/base/test_inputs.lua: oooo
tests/base/test_instance_api.lua: oo
tests/base/test_lua_interpreter.lua: oooooo
tests/base/test_open.lua: ooooooooooo
tests/base/test_opts.lua: o
tests/base/test_preview.lua: o
tests/base/test_quickfix.lua: oo</pre>
