From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2025-11-21
Date: Sat, 22 Nov 2025 10:16:29 +0000
Message-ID: <463867.c3566414868@nixpkgs.nixlore.dev>
In-Reply-To: <463867@nixpkgs.nixlore.dev>
References: <463867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463867#issuecomment-3566414868
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463867`
Commit: `0e42ae7bbf097e06533b451cfcd41ded0f6821d9`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- lua51Packages.telescope-manix
- lua51Packages.telescope-nvim
- luajitPackages.telescope-manix
- luajitPackages.telescope-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.sg-nvim
- vimPlugins.telescope-manix
- vimPlugins.telescope-nvim
- vimPlugins.vectorcode-nvim

  :white_check_mark: 46 packages built:

- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.lualine-nvim
- lua51Packages.luautf8
- lua51Packages.neotest
- lua51Packages.nvim-cmp
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.lualine-nvim
- lua53Packages.luautf8
- lua53Packages.neotest
- lua53Packages.nvim-cmp
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.lualine-nvim
- lua54Packages.luautf8
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.lualine-nvim
- luajitPackages.luautf8
- luajitPackages.neotest
- luajitPackages.nvim-cmp
- mudlet
- openrussian-cli
- rusty-path-of-building
- sile
- sile.dev
- sile.doc
- sile.man
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neotest
- vimPlugins.nvim-cmp
- vimPlugins.rustaceanvim

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- lua51Packages.telescope-manix
- lua51Packages.telescope-nvim
- luajitPackages.telescope-manix
- luajitPackages.telescope-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.sg-nvim
- vimPlugins.telescope-manix
- vimPlugins.telescope-nvim

  :white_check_mark: 46 packages built:

- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.lualine-nvim
- lua51Packages.luautf8
- lua51Packages.neotest
- lua51Packages.nvim-cmp
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.lualine-nvim
- lua53Packages.luautf8
- lua53Packages.neotest
- lua53Packages.nvim-cmp
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.lualine-nvim
- lua54Packages.luautf8
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.lualine-nvim
- luajitPackages.luautf8
- luajitPackages.neotest
- luajitPackages.nvim-cmp
- mudlet
- openrussian-cli
- rusty-path-of-building
- sile
- sile.dev
- sile.doc
- sile.man
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neotest
- vimPlugins.nvim-cmp
- vimPlugins.rustaceanvim

---
### `x86_64-darwin`

  :x: 9 packages failed to build:

- lua51Packages.telescope-manix
- lua51Packages.telescope-nvim
- luajitPackages.telescope-manix
- luajitPackages.telescope-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.sg-nvim
- vimPlugins.telescope-manix
- vimPlugins.telescope-nvim
- vimPlugins.vectorcode-nvim

  :white_check_mark: 44 packages built:

- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.lualine-nvim
- lua51Packages.luautf8
- lua51Packages.neotest
- lua51Packages.nvim-cmp
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.lualine-nvim
- lua53Packages.luautf8
- lua53Packages.neotest
- lua53Packages.nvim-cmp
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.lualine-nvim
- lua54Packages.luautf8
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.lualine-nvim
- luajitPackages.luautf8
- luajitPackages.neotest
- luajitPackages.nvim-cmp
- openrussian-cli
- sile
- sile.dev
- sile.doc
- sile.man
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neotest
- vimPlugins.nvim-cmp
- vimPlugins.rustaceanvim

---
### `aarch64-darwin`

  :x: 9 packages failed to build:

- lua51Packages.telescope-manix
- lua51Packages.telescope-nvim
- luajitPackages.telescope-manix
- luajitPackages.telescope-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.sg-nvim
- vimPlugins.telescope-manix
- vimPlugins.telescope-nvim
- vimPlugins.vectorcode-nvim

  :white_check_mark: 44 packages built:

- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.lualine-nvim
- lua51Packages.luautf8
- lua51Packages.neotest
- lua51Packages.nvim-cmp
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.lualine-nvim
- lua53Packages.luautf8
- lua53Packages.neotest
- lua53Packages.nvim-cmp
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.lualine-nvim
- lua54Packages.luautf8
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.lualine-nvim
- luajitPackages.luautf8
- luajitPackages.neotest
- luajitPackages.nvim-cmp
- openrussian-cli
- sile
- sile.dev
- sile.doc
- sile.man
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neotest
- vimPlugins.nvim-cmp
- vimPlugins.rustaceanvim

---

Error logs: `x86_64-linux`

lua51Packages.telescope-nvim
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
substituteStream() in derivation lua5.1-telescope.nvim-scm-1: ERROR: pattern \&#x27;autoload\&#x27;\, doesn&#x27;t match anything in file &#x27;/build/telescope.nvim-scm-1.rockspec&#x27;</pre>

luajitPackages.telescope-nvim
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
substituteStream() in derivation luajit2.1-telescope.nvim-scm-1: ERROR: pattern \&#x27;autoload\&#x27;\, doesn&#x27;t match anything in file &#x27;/build/telescope.nvim-scm-1.rockspec&#x27;</pre>

---

Error logs: `aarch64-linux`

lua51Packages.telescope-nvim
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
substituteStream() in derivation lua5.1-telescope.nvim-scm-1: ERROR: pattern \&#x27;autoload\&#x27;\, doesn&#x27;t match anything in file &#x27;/build/telescope.nvim-scm-1.rockspec&#x27;</pre>

luajitPackages.telescope-nvim
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
substituteStream() in derivation luajit2.1-telescope.nvim-scm-1: ERROR: pattern \&#x27;autoload\&#x27;\, doesn&#x27;t match anything in file &#x27;/build/telescope.nvim-scm-1.rockspec&#x27;</pre>

---

Error logs: `x86_64-darwin`

lua51Packages.telescope-nvim
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
substituteStream() in derivation lua5.1-telescope.nvim-scm-1: ERROR: pattern \&#x27;autoload\&#x27;\, doesn&#x27;t match anything in file &#x27;/nix/var/nix/builds/nix-81553-266772447/telescope.nvim-scm-1.rockspec&#x27;</pre>

luajitPackages.telescope-nvim
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
substituteStream() in derivation luajit2.1-telescope.nvim-scm-1: ERROR: pattern \&#x27;autoload\&#x27;\, doesn&#x27;t match anything in file &#x27;/nix/var/nix/builds/nix-31605-1424055102/telescope.nvim-scm-1.rockspec&#x27;</pre>

---

Error logs: `aarch64-darwin`

lua51Packages.telescope-nvim
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
substituteStream() in derivation lua5.1-telescope.nvim-scm-1: ERROR: pattern \&#x27;autoload\&#x27;\, doesn&#x27;t match anything in file &#x27;/nix/var/nix/builds/nix-81861-1876706614/telescope.nvim-scm-1.rockspec&#x27;</pre>

luajitPackages.telescope-nvim
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
substituteStream() in derivation luajit2.1-telescope.nvim-scm-1: ERROR: pattern \&#x27;autoload\&#x27;\, doesn&#x27;t match anything in file &#x27;/nix/var/nix/builds/nix-55776-1999960562/telescope.nvim-scm-1.rockspec&#x27;</pre>
