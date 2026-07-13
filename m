From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] luaPackages: update on 2026-07-13
Date: Mon, 13 Jul 2026 21:20:45 +0000
Message-ID: <541516.c4962793577@nixpkgs.nixlore.dev>
In-Reply-To: <541516@nixpkgs.nixlore.dev>
References: <541516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541516#issuecomment-4962793577
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541516`
Commit: [`63e76da7ab1b87c6ef0786a4a522fd7ef9e99948`](https://github.com/NixOS/nixpkgs/commit/63e76da7ab1b87c6ef0786a4a522fd7ef9e99948) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63e76da7ab1b87c6ef0786a4a522fd7ef9e99948..pull/541516/head))
Merge: [`6b15aab270444a33964b85666d1a2b2e24fd8450`](https://github.com/NixOS/nixpkgs/commit/6b15aab270444a33964b85666d1a2b2e24fd8450)

Logs: https://github.com/mrcjkb/nixpkgs-review-gha/actions/runs/29285329319/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pinnacle

  :white_check_mark: 53 packages built:

- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6
- lua51Packages.compat53
- lua51Packages.cyan
- lua51Packages.grug-far-nvim
- lua51Packages.http
- lua51Packages.nvim-cmp
- lua51Packages.sofa
- lua51Packages.teal-language-server
- lua51Packages.tl
- luaPackages.compat53 (lua52Packages.compat53)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.http (lua52Packages.http)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tl (lua52Packages.tl)
- lua53Packages.compat53
- lua53Packages.cyan
- lua53Packages.grug-far-nvim
- lua53Packages.http
- lua53Packages.nvim-cmp
- lua53Packages.sofa
- lua53Packages.teal-language-server
- lua53Packages.tl
- lua54Packages.compat53
- lua54Packages.cyan
- lua54Packages.grug-far-nvim
- lua54Packages.http
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tl
- lua55Packages.compat53
- lua55Packages.cyan
- lua55Packages.grug-far-nvim
- lua55Packages.teal-language-server
- lua55Packages.tl
- luajitPackages.compat53
- luajitPackages.cyan
- luajitPackages.grug-far-nvim
- luajitPackages.http
- luajitPackages.nvim-cmp
- luajitPackages.sofa
- luajitPackages.teal-language-server
- luajitPackages.tl
- sile
- vimPlugins.corePlugins
- vimPlugins.grug-far-nvim
- vimPlugins.nvim-cmp
- vimPlugins.sg-nvim
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pinnacle

  :white_check_mark: 52 packages built:

- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6
- lua51Packages.compat53
- lua51Packages.cyan
- lua51Packages.grug-far-nvim
- lua51Packages.http
- lua51Packages.nvim-cmp
- lua51Packages.sofa
- lua51Packages.teal-language-server
- lua51Packages.tl
- luaPackages.compat53 (lua52Packages.compat53)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.http (lua52Packages.http)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tl (lua52Packages.tl)
- lua53Packages.compat53
- lua53Packages.cyan
- lua53Packages.grug-far-nvim
- lua53Packages.http
- lua53Packages.nvim-cmp
- lua53Packages.sofa
- lua53Packages.teal-language-server
- lua53Packages.tl
- lua54Packages.compat53
- lua54Packages.cyan
- lua54Packages.grug-far-nvim
- lua54Packages.http
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tl
- lua55Packages.compat53
- lua55Packages.cyan
- lua55Packages.grug-far-nvim
- lua55Packages.teal-language-server
- lua55Packages.tl
- luajitPackages.compat53
- luajitPackages.cyan
- luajitPackages.grug-far-nvim
- luajitPackages.http
- luajitPackages.nvim-cmp
- luajitPackages.sofa
- luajitPackages.teal-language-server
- luajitPackages.tl
- sile
- vimPlugins.corePlugins
- vimPlugins.grug-far-nvim
- vimPlugins.nvim-cmp
- vimPlugins.sg-nvim

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6

  :white_check_mark: 49 packages built:

- lua51Packages.compat53
- lua51Packages.cyan
- lua51Packages.grug-far-nvim
- lua51Packages.http
- lua51Packages.nvim-cmp
- lua51Packages.sofa
- lua51Packages.teal-language-server
- lua51Packages.tl
- luaPackages.compat53 (lua52Packages.compat53)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.http (lua52Packages.http)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tl (lua52Packages.tl)
- lua53Packages.compat53
- lua53Packages.cyan
- lua53Packages.grug-far-nvim
- lua53Packages.http
- lua53Packages.nvim-cmp
- lua53Packages.sofa
- lua53Packages.teal-language-server
- lua53Packages.tl
- lua54Packages.compat53
- lua54Packages.cyan
- lua54Packages.grug-far-nvim
- lua54Packages.http
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tl
- lua55Packages.compat53
- lua55Packages.cyan
- lua55Packages.grug-far-nvim
- lua55Packages.teal-language-server
- lua55Packages.tl
- luajitPackages.compat53
- luajitPackages.cyan
- luajitPackages.grug-far-nvim
- luajitPackages.http
- luajitPackages.nvim-cmp
- luajitPackages.sofa
- luajitPackages.teal-language-server
- luajitPackages.tl
- sile
- vimPlugins.corePlugins
- vimPlugins.grug-far-nvim
- vimPlugins.nvim-cmp
- vimPlugins.sg-nvim
