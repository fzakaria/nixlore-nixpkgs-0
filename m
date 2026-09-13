From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.lz-n: 2.11.3-1 -> 3.1.0-1
Date: Sun, 13 Sep 2026 07:24:13 +0000
Message-ID: <562682.c5651920705@nixpkgs.nixlore.dev>
In-Reply-To: <562682@nixpkgs.nixlore.dev>
References: <562682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562682#issuecomment-5651920705
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 562682`
Commit: [`4713d84cd78a3a9d60879263f5338547543161bd`](https://github.com/NixOS/nixpkgs/commit/4713d84cd78a3a9d60879263f5338547543161bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4713d84cd78a3a9d60879263f5338547543161bd..pull/562682/head))
Merge: [`98c8255a4214394ab7b4f3681b664fb21f7eed20`](https://github.com/NixOS/nixpkgs/commit/98c8255a4214394ab7b4f3681b664fb21f7eed20)

Logs: https://github.com/mrcjkb/nixpkgs-review-gha/actions/runs/34744984444/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- lua51Packages.lzn-auto-require
- luajitPackages.lzn-auto-require
- vimPlugins.lzn-auto-require

  :white_check_mark: 6 packages built:

- lua51Packages.lz-n
- lua51Packages.rocks-lazy-nvim
- luajitPackages.lz-n
- luajitPackages.rocks-lazy-nvim
- vimPlugins.lz-n
- vimPlugins.rocks-lazy-nvim

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- lua51Packages.lzn-auto-require
- luajitPackages.lzn-auto-require
- vimPlugins.lzn-auto-require

  :white_check_mark: 6 packages built:

- lua51Packages.lz-n
- lua51Packages.rocks-lazy-nvim
- luajitPackages.lz-n
- luajitPackages.rocks-lazy-nvim
- vimPlugins.lz-n
- vimPlugins.rocks-lazy-nvim

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- lua51Packages.lzn-auto-require
- luajitPackages.lzn-auto-require
- vimPlugins.lzn-auto-require

  :white_check_mark: 6 packages built:

- lua51Packages.lz-n
- lua51Packages.rocks-lazy-nvim
- luajitPackages.lz-n
- luajitPackages.rocks-lazy-nvim
- vimPlugins.lz-n
- vimPlugins.rocks-lazy-nvim
