From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: do not run unnecessary autoreconf
Date: Fri, 18 Sep 2026 04:03:55 +0000
Message-ID: <562148.r5244134504@nixpkgs.nixlore.dev>
In-Reply-To: <562148@nixpkgs.nixlore.dev>
References: <562148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562148#pullrequestreview-5244134504
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562148 --package util-linuxMinimal`
Commit: `b1a505fe964264c673a3c00f926383ec7494aa7a`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- util-linuxMinimal
- util-linuxMinimal.bin (util-linuxMinimal.bin.bin, util-linuxMinimal.bin.debug, util-linuxMinimal.bin.dev, util-linuxMinimal.bin.lib, util-linuxMinimal.bin.login, util-linuxMinimal.bin.man, util-linuxMinimal.bin.mount, util-linuxMinimal.bin.swap)
- util-linuxMinimal.debug (util-linuxMinimal.debug.bin, util-linuxMinimal.debug.debug, util-linuxMinimal.debug.dev, util-linuxMinimal.debug.lib, util-linuxMinimal.debug.login, util-linuxMinimal.debug.man, util-linuxMinimal.debug.mount, util-linuxMinimal.debug.swap)
- util-linuxMinimal.dev (util-linuxMinimal.dev.bin, util-linuxMinimal.dev.debug, util-linuxMinimal.dev.dev, util-linuxMinimal.dev.lib, util-linuxMinimal.dev.login, util-linuxMinimal.dev.man, util-linuxMinimal.dev.mount, util-linuxMinimal.dev.swap)
- util-linuxMinimal.lib (util-linuxMinimal.lib.bin, util-linuxMinimal.lib.debug, util-linuxMinimal.lib.dev, util-linuxMinimal.lib.lib, util-linuxMinimal.lib.login, util-linuxMinimal.lib.man, util-linuxMinimal.lib.mount, util-linuxMinimal.lib.swap)
- util-linuxMinimal.login (util-linuxMinimal.login.bin, util-linuxMinimal.login.debug, util-linuxMinimal.login.dev, util-linuxMinimal.login.lib, util-linuxMinimal.login.login, util-linuxMinimal.login.man, util-linuxMinimal.login.mount, util-linuxMinimal.login.swap)
- util-linuxMinimal.man (util-linuxMinimal.man.bin, util-linuxMinimal.man.debug, util-linuxMinimal.man.dev, util-linuxMinimal.man.lib, util-linuxMinimal.man.login, util-linuxMinimal.man.man, util-linuxMinimal.man.mount, util-linuxMinimal.man.swap)
- util-linuxMinimal.mount (util-linuxMinimal.mount.bin, util-linuxMinimal.mount.debug, util-linuxMinimal.mount.dev, util-linuxMinimal.mount.lib, util-linuxMinimal.mount.login, util-linuxMinimal.mount.man, util-linuxMinimal.mount.mount, util-linuxMinimal.mount.swap)
- util-linuxMinimal.swap (util-linuxMinimal.swap.bin, util-linuxMinimal.swap.debug, util-linuxMinimal.swap.dev, util-linuxMinimal.swap.lib, util-linuxMinimal.swap.login, util-linuxMinimal.swap.man, util-linuxMinimal.swap.mount, util-linuxMinimal.swap.swap)

Thanks! (edit: wat, looks like a transient failure)

Reviewed-by: numinit <numinit@users.noreply.github.com>
