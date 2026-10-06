From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luacheck: fix startup with Lua 5.5
Date: Tue, 06 Oct 2026 22:00:13 +0000
Message-ID: <571062.c6026235959@nixpkgs.nixlore.dev>
In-Reply-To: <571062@nixpkgs.nixlore.dev>
References: <571062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571062#issuecomment-6026235959
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571062`
Commit: `a03e8443b1731d907924b6d529a34cd28c78bd5c`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.writers.simple.luaNoLibs

  ✅ 8 packages built:

- lua51Packages.luacheck
- luaPackages.luacheck (lua52Packages.luacheck)
- lua53Packages.luacheck
- lua54Packages.luacheck
- lua55Packages.luacheck
- luajitPackages.luacheck
- nelua
- sile

---
### `aarch64-linux`

  ⏩ 1 package blacklisted:

- tests.writers.simple.luaNoLibs

  ✅ 8 packages built:

- luaPackages.luacheck (lua52Packages.luacheck)
- lua53Packages.luacheck
- lua51Packages.luacheck
- lua54Packages.luacheck
- lua55Packages.luacheck
- nelua
- luajitPackages.luacheck
- sile
