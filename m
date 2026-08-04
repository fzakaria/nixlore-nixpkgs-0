From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.39.7 -> 0.40.1
Date: Tue, 04 Aug 2026 10:23:21 +0000
Message-ID: <548977.c5177694477@nixpkgs.nixlore.dev>
In-Reply-To: <548977@nixpkgs.nixlore.dev>
References: <548977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548977#issuecomment-5177694477
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548977`
Commit: [`55197aa012a53a28dff0503f190d967ad220f95e`](https://github.com/NixOS/nixpkgs/commit/55197aa012a53a28dff0503f190d967ad220f95e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55197aa012a53a28dff0503f190d967ad220f95e..pull/548977/head))
Merge: [`fbc151fc8bf821010a851c7a368724b2e3c476cb`](https://github.com/NixOS/nixpkgs/commit/fbc151fc8bf821010a851c7a368724b2e3c476cb)

Logs: https://github.com/mrcjkb/nixpkgs-review-gha/actions/runs/30865058370/attempts/2

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- lua51Packages.lux-lua
- luaPackages.lux-lua (lua52Packages.lux-lua)
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua

  :white_check_mark: 1 package built:

- lux-cli

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- lua51Packages.lux-lua
- luaPackages.lux-lua (lua52Packages.lux-lua)
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua

  :white_check_mark: 1 package built:

- lux-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- lua51Packages.lux-lua
- luaPackages.lux-lua (lua52Packages.lux-lua)
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua

  :white_check_mark: 1 package built:

- lux-cli
