From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaposix: propagate bit32 only on Lua 5.1
Date: Sat, 10 Oct 2026 05:10:05 +0000
Message-ID: <572340.c6094077163@nixpkgs.nixlore.dev>
In-Reply-To: <572340@nixpkgs.nixlore.dev>
References: <572340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572340#issuecomment-6094077163
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572340`
Commit: `27104fb120f679b181438497be9c9e295408722f`

---
### `x86_64-linux`

  ✅ 7 packages built:

- luaPackages.luaposix (lua52Packages.luaposix)
- lua53Packages.readline
- lua54Packages.luaposix
- lua54Packages.readline
- luaPackages.readline (lua52Packages.readline)
- lua53Packages.luaposix
- pinnacle

---
### `aarch64-linux`

  ✅ 6 packages built:

- luaPackages.luaposix (lua52Packages.luaposix)
- luaPackages.readline (lua52Packages.readline)
- lua53Packages.readline
- lua54Packages.luaposix
- lua54Packages.readline
- lua53Packages.luaposix

---
### `aarch64-darwin`

  ✅ 6 packages built:

- luaPackages.luaposix (lua52Packages.luaposix)
- lua53Packages.readline
- lua54Packages.luaposix
- lua54Packages.readline
- luaPackages.readline (lua52Packages.readline)
- lua53Packages.luaposix
