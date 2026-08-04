From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nlua: keep the full shebang
Date: Tue, 04 Aug 2026 21:08:41 +0000
Message-ID: <549290.c5184649745@nixpkgs.nixlore.dev>
In-Reply-To: <549290@nixpkgs.nixlore.dev>
References: <549290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549290#issuecomment-5184649745
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549290`
Commit: [`c1acac5d6955debc57d1aad20816b9262d730551`](https://github.com/NixOS/nixpkgs/commit/c1acac5d6955debc57d1aad20816b9262d730551) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1acac5d6955debc57d1aad20816b9262d730551..pull/549290/head))
Merge: [`13c93b6cc0011c00c837bcc19b7f6ade987add5d`](https://github.com/NixOS/nixpkgs/commit/13c93b6cc0011c00c837bcc19b7f6ade987add5d)

Logs: https://github.com/mrcjkb/nixpkgs-review-gha/actions/runs/30950702965/attempts/1

---
### `x86_64-linux`

  :x: 53 packages failed to build:

- lua51Packages.haskell-tools-nvim
- lua51Packages.lualine-nvim
- lua51Packages.lz-n
- lua51Packages.lzn-auto-require
- lua51Packages.neorg
- lua51Packages.neorg-interim-ls
- lua51Packages.neotest
- lua51Packages.neotest-nix
- lua51Packages.nvim-nio
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-lazy-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.lualine-nvim
- luajitPackages.lz-n
- luajitPackages.lzn-auto-require
- luajitPackages.neorg
- luajitPackages.neorg-interim-ls
- luajitPackages.neotest
- luajitPackages.neotest-nix
- luajitPackages.nvim-nio
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-lazy-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neorg-interim-ls
- vimPlugins.neotest
- vimPlugins.neotest-nix
- vimPlugins.nvim-nio
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-lazy-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

  :white_check_mark: 17 packages built:

- lua51Packages.grug-far-nvim
- lua51Packages.nlua
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.neotest-nix (lua52Packages.neotest-nix)
- luaPackages.nlua (lua52Packages.nlua)
- lua53Packages.neotest
- lua53Packages.neotest-nix
- lua53Packages.nlua
- lua54Packages.neotest
- lua54Packages.neotest-nix
- lua54Packages.nlua
- lua55Packages.neotest
- lua55Packages.neotest-nix
- lua55Packages.nlua
- luajitPackages.grug-far-nvim
- luajitPackages.nlua
- vimPlugins.grug-far-nvim

---
### `aarch64-linux`

  :x: 53 packages failed to build:

- lua51Packages.haskell-tools-nvim
- lua51Packages.lualine-nvim
- lua51Packages.lz-n
- lua51Packages.lzn-auto-require
- lua51Packages.neorg
- lua51Packages.neorg-interim-ls
- lua51Packages.neotest
- lua51Packages.neotest-nix
- lua51Packages.nvim-nio
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-lazy-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.lualine-nvim
- luajitPackages.lz-n
- luajitPackages.lzn-auto-require
- luajitPackages.neorg
- luajitPackages.neorg-interim-ls
- luajitPackages.neotest
- luajitPackages.neotest-nix
- luajitPackages.nvim-nio
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-lazy-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neorg-interim-ls
- vimPlugins.neotest
- vimPlugins.neotest-nix
- vimPlugins.nvim-nio
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-lazy-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

  :white_check_mark: 17 packages built:

- lua51Packages.grug-far-nvim
- lua51Packages.nlua
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.neotest-nix (lua52Packages.neotest-nix)
- luaPackages.nlua (lua52Packages.nlua)
- lua53Packages.neotest
- lua53Packages.neotest-nix
- lua53Packages.nlua
- lua54Packages.neotest
- lua54Packages.neotest-nix
- lua54Packages.nlua
- lua55Packages.neotest
- lua55Packages.neotest-nix
- lua55Packages.nlua
- luajitPackages.grug-far-nvim
- luajitPackages.nlua
- vimPlugins.grug-far-nvim

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 53 packages failed to build:

- lua51Packages.haskell-tools-nvim
- lua51Packages.lualine-nvim
- lua51Packages.lz-n
- lua51Packages.lzn-auto-require
- lua51Packages.neorg
- lua51Packages.neorg-interim-ls
- lua51Packages.neotest
- lua51Packages.neotest-nix
- lua51Packages.nvim-nio
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-lazy-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.lualine-nvim
- luajitPackages.lz-n
- luajitPackages.lzn-auto-require
- luajitPackages.neorg
- luajitPackages.neorg-interim-ls
- luajitPackages.neotest
- luajitPackages.neotest-nix
- luajitPackages.nvim-nio
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-lazy-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neorg-interim-ls
- vimPlugins.neotest
- vimPlugins.neotest-nix
- vimPlugins.nvim-nio
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-lazy-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

  :white_check_mark: 6 packages built:

- lua51Packages.nlua
- luaPackages.nlua (lua52Packages.nlua)
- lua53Packages.nlua
- lua54Packages.nlua
- lua55Packages.nlua
- luajitPackages.nlua
