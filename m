From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: CVE-2025-8714 + CVE-2025-8715
Date: Fri, 15 Aug 2025 06:23:25 +0000
Message-ID: <433756.c3190751377@nixpkgs.nixlore.dev>
In-Reply-To: <433756@nixpkgs.nixlore.dev>
References: <433756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433756#issuecomment-3190751377
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433756 --package postgresql_14 --package postgresql_15 --package postgresql_16 --package postgresql_17 --package postgresql_13`
Commit: `dec4bd36d63851f3a0e25a10f2d224c56bbf2096`

---
### `x86_64-linux`

  :white_check_mark: 50 packages built:

- postgresql_13
- postgresql_13.debug (postgresql_13.debug.debug, postgresql_13.debug.dev, postgresql_13.debug.doc, postgresql_13.debug.jit, postgresql_13.debug.lib, postgresql_13.debug.man, postgresql_13.debug.plperl, postgresql_13.debug.plpython3, postgresql_13.debug.pltcl)
- postgresql_13.dev (postgresql_13.dev.debug, postgresql_13.dev.dev, postgresql_13.dev.doc, postgresql_13.dev.jit, postgresql_13.dev.lib, postgresql_13.dev.man, postgresql_13.dev.plperl, postgresql_13.dev.plpython3, postgresql_13.dev.pltcl)
- postgresql_13.doc (postgresql_13.doc.debug, postgresql_13.doc.dev, postgresql_13.doc.doc, postgresql_13.doc.jit, postgresql_13.doc.lib, postgresql_13.doc.man, postgresql_13.doc.plperl, postgresql_13.doc.plpython3, postgresql_13.doc.pltcl)
- postgresql_13.jit (postgresql_13.jit.debug, postgresql_13.jit.dev, postgresql_13.jit.doc, postgresql_13.jit.jit, postgresql_13.jit.lib, postgresql_13.jit.man, postgresql_13.jit.plperl, postgresql_13.jit.plpython3, postgresql_13.jit.pltcl)
- postgresql_13.lib (postgresql_13.lib.debug, postgresql_13.lib.dev, postgresql_13.lib.doc, postgresql_13.lib.jit, postgresql_13.lib.lib, postgresql_13.lib.man, postgresql_13.lib.plperl, postgresql_13.lib.plpython3, postgresql_13.lib.pltcl)
- postgresql_13.man (postgresql_13.man.debug, postgresql_13.man.dev, postgresql_13.man.doc, postgresql_13.man.jit, postgresql_13.man.lib, postgresql_13.man.man, postgresql_13.man.plperl, postgresql_13.man.plpython3, postgresql_13.man.pltcl)
- postgresql_13.plperl (postgresql_13.plperl.debug, postgresql_13.plperl.dev, postgresql_13.plperl.doc, postgresql_13.plperl.jit, postgresql_13.plperl.lib, postgresql_13.plperl.man, postgresql_13.plperl.plperl, postgresql_13.plperl.plpython3, postgresql_13.plperl.pltcl)
- postgresql_13.plpython3 (postgresql_13.plpython3.debug, postgresql_13.plpython3.dev, postgresql_13.plpython3.doc, postgresql_13.plpython3.jit, postgresql_13.plpython3.lib, postgresql_13.plpython3.man, postgresql_13.plpython3.plperl, postgresql_13.plpython3.plpython3, postgresql_13.plpython3.pltcl)
- postgresql_13.pltcl (postgresql_13.pltcl.debug, postgresql_13.pltcl.dev, postgresql_13.pltcl.doc, postgresql_13.pltcl.jit, postgresql_13.pltcl.lib, postgresql_13.pltcl.man, postgresql_13.pltcl.plperl, postgresql_13.pltcl.plpython3, postgresql_13.pltcl.pltcl)
- postgresql_14
- postgresql_14.debug (postgresql_14.debug.debug, postgresql_14.debug.dev, postgresql_14.debug.doc, postgresql_14.debug.jit, postgresql_14.debug.lib, postgresql_14.debug.man, postgresql_14.debug.plperl, postgresql_14.debug.plpython3, postgresql_14.debug.pltcl)
- postgresql_14.dev (postgresql_14.dev.debug, postgresql_14.dev.dev, postgresql_14.dev.doc, postgresql_14.dev.jit, postgresql_14.dev.lib, postgresql_14.dev.man, postgresql_14.dev.plperl, postgresql_14.dev.plpython3, postgresql_14.dev.pltcl)
- postgresql_14.doc (postgresql_14.doc.debug, postgresql_14.doc.dev, postgresql_14.doc.doc, postgresql_14.doc.jit, postgresql_14.doc.lib, postgresql_14.doc.man, postgresql_14.doc.plperl, postgresql_14.doc.plpython3, postgresql_14.doc.pltcl)
- postgresql_14.jit (postgresql_14.jit.debug, postgresql_14.jit.dev, postgresql_14.jit.doc, postgresql_14.jit.jit, postgresql_14.jit.lib, postgresql_14.jit.man, postgresql_14.jit.plperl, postgresql_14.jit.plpython3, postgresql_14.jit.pltcl)
- postgresql_14.lib (postgresql_14.lib.debug, postgresql_14.lib.dev, postgresql_14.lib.doc, postgresql_14.lib.jit, postgresql_14.lib.lib, postgresql_14.lib.man, postgresql_14.lib.plperl, postgresql_14.lib.plpython3, postgresql_14.lib.pltcl)
- postgresql_14.man (postgresql_14.man.debug, postgresql_14.man.dev, postgresql_14.man.doc, postgresql_14.man.jit, postgresql_14.man.lib, postgresql_14.man.man, postgresql_14.man.plperl, postgresql_14.man.plpython3, postgresql_14.man.pltcl)
- postgresql_14.plperl (postgresql_14.plperl.debug, postgresql_14.plperl.dev, postgresql_14.plperl.doc, postgresql_14.plperl.jit, postgresql_14.plperl.lib, postgresql_14.plperl.man, postgresql_14.plperl.plperl, postgresql_14.plperl.plpython3, postgresql_14.plperl.pltcl)
- postgresql_14.plpython3 (postgresql_14.plpython3.debug, postgresql_14.plpython3.dev, postgresql_14.plpython3.doc, postgresql_14.plpython3.jit, postgresql_14.plpython3.lib, postgresql_14.plpython3.man, postgresql_14.plpython3.plperl, postgresql_14.plpython3.plpython3, postgresql_14.plpython3.pltcl)
- postgresql_14.pltcl (postgresql_14.pltcl.debug, postgresql_14.pltcl.dev, postgresql_14.pltcl.doc, postgresql_14.pltcl.jit, postgresql_14.pltcl.lib, postgresql_14.pltcl.man, postgresql_14.pltcl.plperl, postgresql_14.pltcl.plpython3, postgresql_14.pltcl.pltcl)
- postgresql_15
- postgresql_15.debug (postgresql_15.debug.debug, postgresql_15.debug.dev, postgresql_15.debug.doc, postgresql_15.debug.jit, postgresql_15.debug.lib, postgresql_15.debug.man, postgresql_15.debug.plperl, postgresql_15.debug.plpython3, postgresql_15.debug.pltcl)
- postgresql_15.dev (postgresql_15.dev.debug, postgresql_15.dev.dev, postgresql_15.dev.doc, postgresql_15.dev.jit, postgresql_15.dev.lib, postgresql_15.dev.man, postgresql_15.dev.plperl, postgresql_15.dev.plpython3, postgresql_15.dev.pltcl)
- postgresql_15.doc (postgresql_15.doc.debug, postgresql_15.doc.dev, postgresql_15.doc.doc, postgresql_15.doc.jit, postgresql_15.doc.lib, postgresql_15.doc.man, postgresql_15.doc.plperl, postgresql_15.doc.plpython3, postgresql_15.doc.pltcl)
- postgresql_15.jit (postgresql_15.jit.debug, postgresql_15.jit.dev, postgresql_15.jit.doc, postgresql_15.jit.jit, postgresql_15.jit.lib, postgresql_15.jit.man, postgresql_15.jit.plperl, postgresql_15.jit.plpython3, postgresql_15.jit.pltcl)
- postgresql_15.lib (postgresql_15.lib.debug, postgresql_15.lib.dev, postgresql_15.lib.doc, postgresql_15.lib.jit, postgresql_15.lib.lib, postgresql_15.lib.man, postgresql_15.lib.plperl, postgresql_15.lib.plpython3, postgresql_15.lib.pltcl)
- postgresql_15.man (postgresql_15.man.debug, postgresql_15.man.dev, postgresql_15.man.doc, postgresql_15.man.jit, postgresql_15.man.lib, postgresql_15.man.man, postgresql_15.man.plperl, postgresql_15.man.plpython3, postgresql_15.man.pltcl)
- postgresql_15.plperl (postgresql_15.plperl.debug, postgresql_15.plperl.dev, postgresql_15.plperl.doc, postgresql_15.plperl.jit, postgresql_15.plperl.lib, postgresql_15.plperl.man, postgresql_15.plperl.plperl, postgresql_15.plperl.plpython3, postgresql_15.plperl.pltcl)
- postgresql_15.plpython3 (postgresql_15.plpython3.debug, postgresql_15.plpython3.dev, postgresql_15.plpython3.doc, postgresql_15.plpython3.jit, postgresql_15.plpython3.lib, postgresql_15.plpython3.man, postgresql_15.plpython3.plperl, postgresql_15.plpython3.plpython3, postgresql_15.plpython3.pltcl)
- postgresql_15.pltcl (postgresql_15.pltcl.debug, postgresql_15.pltcl.dev, postgresql_15.pltcl.doc, postgresql_15.pltcl.jit, postgresql_15.pltcl.lib, postgresql_15.pltcl.man, postgresql_15.pltcl.plperl, postgresql_15.pltcl.plpython3, postgresql_15.pltcl.pltcl)
- postgresql_16
- postgresql_16.debug (postgresql_16.debug.debug, postgresql_16.debug.dev, postgresql_16.debug.doc, postgresql_16.debug.jit, postgresql_16.debug.lib, postgresql_16.debug.man, postgresql_16.debug.plperl, postgresql_16.debug.plpython3, postgresql_16.debug.pltcl)
- postgresql_16.dev (postgresql_16.dev.debug, postgresql_16.dev.dev, postgresql_16.dev.doc, postgresql_16.dev.jit, postgresql_16.dev.lib, postgresql_16.dev.man, postgresql_16.dev.plperl, postgresql_16.dev.plpython3, postgresql_16.dev.pltcl)
- postgresql_16.doc (postgresql_16.doc.debug, postgresql_16.doc.dev, postgresql_16.doc.doc, postgresql_16.doc.jit, postgresql_16.doc.lib, postgresql_16.doc.man, postgresql_16.doc.plperl, postgresql_16.doc.plpython3, postgresql_16.doc.pltcl)
- postgresql_16.jit (postgresql_16.jit.debug, postgresql_16.jit.dev, postgresql_16.jit.doc, postgresql_16.jit.jit, postgresql_16.jit.lib, postgresql_16.jit.man, postgresql_16.jit.plperl, postgresql_16.jit.plpython3, postgresql_16.jit.pltcl)
- postgresql_16.lib (postgresql_16.lib.debug, postgresql_16.lib.dev, postgresql_16.lib.doc, postgresql_16.lib.jit, postgresql_16.lib.lib, postgresql_16.lib.man, postgresql_16.lib.plperl, postgresql_16.lib.plpython3, postgresql_16.lib.pltcl)
- postgresql_16.man (postgresql_16.man.debug, postgresql_16.man.dev, postgresql_16.man.doc, postgresql_16.man.jit, postgresql_16.man.lib, postgresql_16.man.man, postgresql_16.man.plperl, postgresql_16.man.plpython3, postgresql_16.man.pltcl)
- postgresql_16.plperl (postgresql_16.plperl.debug, postgresql_16.plperl.dev, postgresql_16.plperl.doc, postgresql_16.plperl.jit, postgresql_16.plperl.lib, postgresql_16.plperl.man, postgresql_16.plperl.plperl, postgresql_16.plperl.plpython3, postgresql_16.plperl.pltcl)
- postgresql_16.plpython3 (postgresql_16.plpython3.debug, postgresql_16.plpython3.dev, postgresql_16.plpython3.doc, postgresql_16.plpython3.jit, postgresql_16.plpython3.lib, postgresql_16.plpython3.man, postgresql_16.plpython3.plperl, postgresql_16.plpython3.plpython3, postgresql_16.plpython3.pltcl)
- postgresql_16.pltcl (postgresql_16.pltcl.debug, postgresql_16.pltcl.dev, postgresql_16.pltcl.doc, postgresql_16.pltcl.jit, postgresql_16.pltcl.lib, postgresql_16.pltcl.man, postgresql_16.pltcl.plperl, postgresql_16.pltcl.plpython3, postgresql_16.pltcl.pltcl)
- postgresql_17
- postgresql_17.debug (postgresql_17.debug.debug, postgresql_17.debug.dev, postgresql_17.debug.doc, postgresql_17.debug.jit, postgresql_17.debug.lib, postgresql_17.debug.man, postgresql_17.debug.plperl, postgresql_17.debug.plpython3, postgresql_17.debug.pltcl)
- postgresql_17.dev (postgresql_17.dev.debug, postgresql_17.dev.dev, postgresql_17.dev.doc, postgresql_17.dev.jit, postgresql_17.dev.lib, postgresql_17.dev.man, postgresql_17.dev.plperl, postgresql_17.dev.plpython3, postgresql_17.dev.pltcl)
- postgresql_17.doc (postgresql_17.doc.debug, postgresql_17.doc.dev, postgresql_17.doc.doc, postgresql_17.doc.jit, postgresql_17.doc.lib, postgresql_17.doc.man, postgresql_17.doc.plperl, postgresql_17.doc.plpython3, postgresql_17.doc.pltcl)
- postgresql_17.jit (postgresql_17.jit.debug, postgresql_17.jit.dev, postgresql_17.jit.doc, postgresql_17.jit.jit, postgresql_17.jit.lib, postgresql_17.jit.man, postgresql_17.jit.plperl, postgresql_17.jit.plpython3, postgresql_17.jit.pltcl)
- postgresql_17.lib (postgresql_17.lib.debug, postgresql_17.lib.dev, postgresql_17.lib.doc, postgresql_17.lib.jit, postgresql_17.lib.lib, postgresql_17.lib.man, postgresql_17.lib.plperl, postgresql_17.lib.plpython3, postgresql_17.lib.pltcl)
- postgresql_17.man (postgresql_17.man.debug, postgresql_17.man.dev, postgresql_17.man.doc, postgresql_17.man.jit, postgresql_17.man.lib, postgresql_17.man.man, postgresql_17.man.plperl, postgresql_17.man.plpython3, postgresql_17.man.pltcl)
- postgresql_17.plperl (postgresql_17.plperl.debug, postgresql_17.plperl.dev, postgresql_17.plperl.doc, postgresql_17.plperl.jit, postgresql_17.plperl.lib, postgresql_17.plperl.man, postgresql_17.plperl.plperl, postgresql_17.plperl.plpython3, postgresql_17.plperl.pltcl)
- postgresql_17.plpython3 (postgresql_17.plpython3.debug, postgresql_17.plpython3.dev, postgresql_17.plpython3.doc, postgresql_17.plpython3.jit, postgresql_17.plpython3.lib, postgresql_17.plpython3.man, postgresql_17.plpython3.plperl, postgresql_17.plpython3.plpython3, postgresql_17.plpython3.pltcl)
- postgresql_17.pltcl (postgresql_17.pltcl.debug, postgresql_17.pltcl.dev, postgresql_17.pltcl.doc, postgresql_17.pltcl.jit, postgresql_17.pltcl.lib, postgresql_17.pltcl.man, postgresql_17.pltcl.plperl, postgresql_17.pltcl.plpython3, postgresql_17.pltcl.pltcl)

---
### `aarch64-linux`

  :white_check_mark: 50 packages built:

- postgresql_13
- postgresql_13.debug (postgresql_13.debug.debug, postgresql_13.debug.dev, postgresql_13.debug.doc, postgresql_13.debug.jit, postgresql_13.debug.lib, postgresql_13.debug.man, postgresql_13.debug.plperl, postgresql_13.debug.plpython3, postgresql_13.debug.pltcl)
- postgresql_13.dev (postgresql_13.dev.debug, postgresql_13.dev.dev, postgresql_13.dev.doc, postgresql_13.dev.jit, postgresql_13.dev.lib, postgresql_13.dev.man, postgresql_13.dev.plperl, postgresql_13.dev.plpython3, postgresql_13.dev.pltcl)
- postgresql_13.doc (postgresql_13.doc.debug, postgresql_13.doc.dev, postgresql_13.doc.doc, postgresql_13.doc.jit, postgresql_13.doc.lib, postgresql_13.doc.man, postgresql_13.doc.plperl, postgresql_13.doc.plpython3, postgresql_13.doc.pltcl)
- postgresql_13.jit (postgresql_13.jit.debug, postgresql_13.jit.dev, postgresql_13.jit.doc, postgresql_13.jit.jit, postgresql_13.jit.lib, postgresql_13.jit.man, postgresql_13.jit.plperl, postgresql_13.jit.plpython3, postgresql_13.jit.pltcl)
- postgresql_13.lib (postgresql_13.lib.debug, postgresql_13.lib.dev, postgresql_13.lib.doc, postgresql_13.lib.jit, postgresql_13.lib.lib, postgresql_13.lib.man, postgresql_13.lib.plperl, postgresql_13.lib.plpython3, postgresql_13.lib.pltcl)
- postgresql_13.man (postgresql_13.man.debug, postgresql_13.man.dev, postgresql_13.man.doc, postgresql_13.man.jit, postgresql_13.man.lib, postgresql_13.man.man, postgresql_13.man.plperl, postgresql_13.man.plpython3, postgresql_13.man.pltcl)
- postgresql_13.plperl (postgresql_13.plperl.debug, postgresql_13.plperl.dev, postgresql_13.plperl.doc, postgresql_13.plperl.jit, postgresql_13.plperl.lib, postgresql_13.plperl.man, postgresql_13.plperl.plperl, postgresql_13.plperl.plpython3, postgresql_13.plperl.pltcl)
- postgresql_13.plpython3 (postgresql_13.plpython3.debug, postgresql_13.plpython3.dev, postgresql_13.plpython3.doc, postgresql_13.plpython3.jit, postgresql_13.plpython3.lib, postgresql_13.plpython3.man, postgresql_13.plpython3.plperl, postgresql_13.plpython3.plpython3, postgresql_13.plpython3.pltcl)
- postgresql_13.pltcl (postgresql_13.pltcl.debug, postgresql_13.pltcl.dev, postgresql_13.pltcl.doc, postgresql_13.pltcl.jit, postgresql_13.pltcl.lib, postgresql_13.pltcl.man, postgresql_13.pltcl.plperl, postgresql_13.pltcl.plpython3, postgresql_13.pltcl.pltcl)
- postgresql_14
- postgresql_14.debug (postgresql_14.debug.debug, postgresql_14.debug.dev, postgresql_14.debug.doc, postgresql_14.debug.jit, postgresql_14.debug.lib, postgresql_14.debug.man, postgresql_14.debug.plperl, postgresql_14.debug.plpython3, postgresql_14.debug.pltcl)
- postgresql_14.dev (postgresql_14.dev.debug, postgresql_14.dev.dev, postgresql_14.dev.doc, postgresql_14.dev.jit, postgresql_14.dev.lib, postgresql_14.dev.man, postgresql_14.dev.plperl, postgresql_14.dev.plpython3, postgresql_14.dev.pltcl)
- postgresql_14.doc (postgresql_14.doc.debug, postgresql_14.doc.dev, postgresql_14.doc.doc, postgresql_14.doc.jit, postgresql_14.doc.lib, postgresql_14.doc.man, postgresql_14.doc.plperl, postgresql_14.doc.plpython3, postgresql_14.doc.pltcl)
- postgresql_14.jit (postgresql_14.jit.debug, postgresql_14.jit.dev, postgresql_14.jit.doc, postgresql_14.jit.jit, postgresql_14.jit.lib, postgresql_14.jit.man, postgresql_14.jit.plperl, postgresql_14.jit.plpython3, postgresql_14.jit.pltcl)
- postgresql_14.lib (postgresql_14.lib.debug, postgresql_14.lib.dev, postgresql_14.lib.doc, postgresql_14.lib.jit, postgresql_14.lib.lib, postgresql_14.lib.man, postgresql_14.lib.plperl, postgresql_14.lib.plpython3, postgresql_14.lib.pltcl)
- postgresql_14.man (postgresql_14.man.debug, postgresql_14.man.dev, postgresql_14.man.doc, postgresql_14.man.jit, postgresql_14.man.lib, postgresql_14.man.man, postgresql_14.man.plperl, postgresql_14.man.plpython3, postgresql_14.man.pltcl)
- postgresql_14.plperl (postgresql_14.plperl.debug, postgresql_14.plperl.dev, postgresql_14.plperl.doc, postgresql_14.plperl.jit, postgresql_14.plperl.lib, postgresql_14.plperl.man, postgresql_14.plperl.plperl, postgresql_14.plperl.plpython3, postgresql_14.plperl.pltcl)
- postgresql_14.plpython3 (postgresql_14.plpython3.debug, postgresql_14.plpython3.dev, postgresql_14.plpython3.doc, postgresql_14.plpython3.jit, postgresql_14.plpython3.lib, postgresql_14.plpython3.man, postgresql_14.plpython3.plperl, postgresql_14.plpython3.plpython3, postgresql_14.plpython3.pltcl)
- postgresql_14.pltcl (postgresql_14.pltcl.debug, postgresql_14.pltcl.dev, postgresql_14.pltcl.doc, postgresql_14.pltcl.jit, postgresql_14.pltcl.lib, postgresql_14.pltcl.man, postgresql_14.pltcl.plperl, postgresql_14.pltcl.plpython3, postgresql_14.pltcl.pltcl)
- postgresql_15
- postgresql_15.debug (postgresql_15.debug.debug, postgresql_15.debug.dev, postgresql_15.debug.doc, postgresql_15.debug.jit, postgresql_15.debug.lib, postgresql_15.debug.man, postgresql_15.debug.plperl, postgresql_15.debug.plpython3, postgresql_15.debug.pltcl)
- postgresql_15.dev (postgresql_15.dev.debug, postgresql_15.dev.dev, postgresql_15.dev.doc, postgresql_15.dev.jit, postgresql_15.dev.lib, postgresql_15.dev.man, postgresql_15.dev.plperl, postgresql_15.dev.plpython3, postgresql_15.dev.pltcl)
- postgresql_15.doc (postgresql_15.doc.debug, postgresql_15.doc.dev, postgresql_15.doc.doc, postgresql_15.doc.jit, postgresql_15.doc.lib, postgresql_15.doc.man, postgresql_15.doc.plperl, postgresql_15.doc.plpython3, postgresql_15.doc.pltcl)
- postgresql_15.jit (postgresql_15.jit.debug, postgresql_15.jit.dev, postgresql_15.jit.doc, postgresql_15.jit.jit, postgresql_15.jit.lib, postgresql_15.jit.man, postgresql_15.jit.plperl, postgresql_15.jit.plpython3, postgresql_15.jit.pltcl)
- postgresql_15.lib (postgresql_15.lib.debug, postgresql_15.lib.dev, postgresql_15.lib.doc, postgresql_15.lib.jit, postgresql_15.lib.lib, postgresql_15.lib.man, postgresql_15.lib.plperl, postgresql_15.lib.plpython3, postgresql_15.lib.pltcl)
- postgresql_15.man (postgresql_15.man.debug, postgresql_15.man.dev, postgresql_15.man.doc, postgresql_15.man.jit, postgresql_15.man.lib, postgresql_15.man.man, postgresql_15.man.plperl, postgresql_15.man.plpython3, postgresql_15.man.pltcl)
- postgresql_15.plperl (postgresql_15.plperl.debug, postgresql_15.plperl.dev, postgresql_15.plperl.doc, postgresql_15.plperl.jit, postgresql_15.plperl.lib, postgresql_15.plperl.man, postgresql_15.plperl.plperl, postgresql_15.plperl.plpython3, postgresql_15.plperl.pltcl)
- postgresql_15.plpython3 (postgresql_15.plpython3.debug, postgresql_15.plpython3.dev, postgresql_15.plpython3.doc, postgresql_15.plpython3.jit, postgresql_15.plpython3.lib, postgresql_15.plpython3.man, postgresql_15.plpython3.plperl, postgresql_15.plpython3.plpython3, postgresql_15.plpython3.pltcl)
- postgresql_15.pltcl (postgresql_15.pltcl.debug, postgresql_15.pltcl.dev, postgresql_15.pltcl.doc, postgresql_15.pltcl.jit, postgresql_15.pltcl.lib, postgresql_15.pltcl.man, postgresql_15.pltcl.plperl, postgresql_15.pltcl.plpython3, postgresql_15.pltcl.pltcl)
- postgresql_16
- postgresql_16.debug (postgresql_16.debug.debug, postgresql_16.debug.dev, postgresql_16.debug.doc, postgresql_16.debug.jit, postgresql_16.debug.lib, postgresql_16.debug.man, postgresql_16.debug.plperl, postgresql_16.debug.plpython3, postgresql_16.debug.pltcl)
- postgresql_16.dev (postgresql_16.dev.debug, postgresql_16.dev.dev, postgresql_16.dev.doc, postgresql_16.dev.jit, postgresql_16.dev.lib, postgresql_16.dev.man, postgresql_16.dev.plperl, postgresql_16.dev.plpython3, postgresql_16.dev.pltcl)
- postgresql_16.doc (postgresql_16.doc.debug, postgresql_16.doc.dev, postgresql_16.doc.doc, postgresql_16.doc.jit, postgresql_16.doc.lib, postgresql_16.doc.man, postgresql_16.doc.plperl, postgresql_16.doc.plpython3, postgresql_16.doc.pltcl)
- postgresql_16.jit (postgresql_16.jit.debug, postgresql_16.jit.dev, postgresql_16.jit.doc, postgresql_16.jit.jit, postgresql_16.jit.lib, postgresql_16.jit.man, postgresql_16.jit.plperl, postgresql_16.jit.plpython3, postgresql_16.jit.pltcl)
- postgresql_16.lib (postgresql_16.lib.debug, postgresql_16.lib.dev, postgresql_16.lib.doc, postgresql_16.lib.jit, postgresql_16.lib.lib, postgresql_16.lib.man, postgresql_16.lib.plperl, postgresql_16.lib.plpython3, postgresql_16.lib.pltcl)
- postgresql_16.man (postgresql_16.man.debug, postgresql_16.man.dev, postgresql_16.man.doc, postgresql_16.man.jit, postgresql_16.man.lib, postgresql_16.man.man, postgresql_16.man.plperl, postgresql_16.man.plpython3, postgresql_16.man.pltcl)
- postgresql_16.plperl (postgresql_16.plperl.debug, postgresql_16.plperl.dev, postgresql_16.plperl.doc, postgresql_16.plperl.jit, postgresql_16.plperl.lib, postgresql_16.plperl.man, postgresql_16.plperl.plperl, postgresql_16.plperl.plpython3, postgresql_16.plperl.pltcl)
- postgresql_16.plpython3 (postgresql_16.plpython3.debug, postgresql_16.plpython3.dev, postgresql_16.plpython3.doc, postgresql_16.plpython3.jit, postgresql_16.plpython3.lib, postgresql_16.plpython3.man, postgresql_16.plpython3.plperl, postgresql_16.plpython3.plpython3, postgresql_16.plpython3.pltcl)
- postgresql_16.pltcl (postgresql_16.pltcl.debug, postgresql_16.pltcl.dev, postgresql_16.pltcl.doc, postgresql_16.pltcl.jit, postgresql_16.pltcl.lib, postgresql_16.pltcl.man, postgresql_16.pltcl.plperl, postgresql_16.pltcl.plpython3, postgresql_16.pltcl.pltcl)
- postgresql_17
- postgresql_17.debug (postgresql_17.debug.debug, postgresql_17.debug.dev, postgresql_17.debug.doc, postgresql_17.debug.jit, postgresql_17.debug.lib, postgresql_17.debug.man, postgresql_17.debug.plperl, postgresql_17.debug.plpython3, postgresql_17.debug.pltcl)
- postgresql_17.dev (postgresql_17.dev.debug, postgresql_17.dev.dev, postgresql_17.dev.doc, postgresql_17.dev.jit, postgresql_17.dev.lib, postgresql_17.dev.man, postgresql_17.dev.plperl, postgresql_17.dev.plpython3, postgresql_17.dev.pltcl)
- postgresql_17.doc (postgresql_17.doc.debug, postgresql_17.doc.dev, postgresql_17.doc.doc, postgresql_17.doc.jit, postgresql_17.doc.lib, postgresql_17.doc.man, postgresql_17.doc.plperl, postgresql_17.doc.plpython3, postgresql_17.doc.pltcl)
- postgresql_17.jit (postgresql_17.jit.debug, postgresql_17.jit.dev, postgresql_17.jit.doc, postgresql_17.jit.jit, postgresql_17.jit.lib, postgresql_17.jit.man, postgresql_17.jit.plperl, postgresql_17.jit.plpython3, postgresql_17.jit.pltcl)
- postgresql_17.lib (postgresql_17.lib.debug, postgresql_17.lib.dev, postgresql_17.lib.doc, postgresql_17.lib.jit, postgresql_17.lib.lib, postgresql_17.lib.man, postgresql_17.lib.plperl, postgresql_17.lib.plpython3, postgresql_17.lib.pltcl)
- postgresql_17.man (postgresql_17.man.debug, postgresql_17.man.dev, postgresql_17.man.doc, postgresql_17.man.jit, postgresql_17.man.lib, postgresql_17.man.man, postgresql_17.man.plperl, postgresql_17.man.plpython3, postgresql_17.man.pltcl)
- postgresql_17.plperl (postgresql_17.plperl.debug, postgresql_17.plperl.dev, postgresql_17.plperl.doc, postgresql_17.plperl.jit, postgresql_17.plperl.lib, postgresql_17.plperl.man, postgresql_17.plperl.plperl, postgresql_17.plperl.plpython3, postgresql_17.plperl.pltcl)
- postgresql_17.plpython3 (postgresql_17.plpython3.debug, postgresql_17.plpython3.dev, postgresql_17.plpython3.doc, postgresql_17.plpython3.jit, postgresql_17.plpython3.lib, postgresql_17.plpython3.man, postgresql_17.plpython3.plperl, postgresql_17.plpython3.plpython3, postgresql_17.plpython3.pltcl)
- postgresql_17.pltcl (postgresql_17.pltcl.debug, postgresql_17.pltcl.dev, postgresql_17.pltcl.doc, postgresql_17.pltcl.jit, postgresql_17.pltcl.lib, postgresql_17.pltcl.man, postgresql_17.pltcl.plperl, postgresql_17.pltcl.plpython3, postgresql_17.pltcl.pltcl)

---
### `x86_64-darwin`

  :white_check_mark: 45 packages built:

- postgresql_13
- postgresql_13.dev (postgresql_13.dev.dev, postgresql_13.dev.doc, postgresql_13.dev.jit, postgresql_13.dev.lib, postgresql_13.dev.man, postgresql_13.dev.plperl, postgresql_13.dev.plpython3, postgresql_13.dev.pltcl)
- postgresql_13.doc (postgresql_13.doc.dev, postgresql_13.doc.doc, postgresql_13.doc.jit, postgresql_13.doc.lib, postgresql_13.doc.man, postgresql_13.doc.plperl, postgresql_13.doc.plpython3, postgresql_13.doc.pltcl)
- postgresql_13.jit (postgresql_13.jit.dev, postgresql_13.jit.doc, postgresql_13.jit.jit, postgresql_13.jit.lib, postgresql_13.jit.man, postgresql_13.jit.plperl, postgresql_13.jit.plpython3, postgresql_13.jit.pltcl)
- postgresql_13.lib (postgresql_13.lib.dev, postgresql_13.lib.doc, postgresql_13.lib.jit, postgresql_13.lib.lib, postgresql_13.lib.man, postgresql_13.lib.plperl, postgresql_13.lib.plpython3, postgresql_13.lib.pltcl)
- postgresql_13.man (postgresql_13.man.dev, postgresql_13.man.doc, postgresql_13.man.jit, postgresql_13.man.lib, postgresql_13.man.man, postgresql_13.man.plperl, postgresql_13.man.plpython3, postgresql_13.man.pltcl)
- postgresql_13.plperl (postgresql_13.plperl.dev, postgresql_13.plperl.doc, postgresql_13.plperl.jit, postgresql_13.plperl.lib, postgresql_13.plperl.man, postgresql_13.plperl.plperl, postgresql_13.plperl.plpython3, postgresql_13.plperl.pltcl)
- postgresql_13.plpython3 (postgresql_13.plpython3.dev, postgresql_13.plpython3.doc, postgresql_13.plpython3.jit, postgresql_13.plpython3.lib, postgresql_13.plpython3.man, postgresql_13.plpython3.plperl, postgresql_13.plpython3.plpython3, postgresql_13.plpython3.pltcl)
- postgresql_13.pltcl (postgresql_13.pltcl.dev, postgresql_13.pltcl.doc, postgresql_13.pltcl.jit, postgresql_13.pltcl.lib, postgresql_13.pltcl.man, postgresql_13.pltcl.plperl, postgresql_13.pltcl.plpython3, postgresql_13.pltcl.pltcl)
- postgresql_14
- postgresql_14.dev (postgresql_14.dev.dev, postgresql_14.dev.doc, postgresql_14.dev.jit, postgresql_14.dev.lib, postgresql_14.dev.man, postgresql_14.dev.plperl, postgresql_14.dev.plpython3, postgresql_14.dev.pltcl)
- postgresql_14.doc (postgresql_14.doc.dev, postgresql_14.doc.doc, postgresql_14.doc.jit, postgresql_14.doc.lib, postgresql_14.doc.man, postgresql_14.doc.plperl, postgresql_14.doc.plpython3, postgresql_14.doc.pltcl)
- postgresql_14.jit (postgresql_14.jit.dev, postgresql_14.jit.doc, postgresql_14.jit.jit, postgresql_14.jit.lib, postgresql_14.jit.man, postgresql_14.jit.plperl, postgresql_14.jit.plpython3, postgresql_14.jit.pltcl)
- postgresql_14.lib (postgresql_14.lib.dev, postgresql_14.lib.doc, postgresql_14.lib.jit, postgresql_14.lib.lib, postgresql_14.lib.man, postgresql_14.lib.plperl, postgresql_14.lib.plpython3, postgresql_14.lib.pltcl)
- postgresql_14.man (postgresql_14.man.dev, postgresql_14.man.doc, postgresql_14.man.jit, postgresql_14.man.lib, postgresql_14.man.man, postgresql_14.man.plperl, postgresql_14.man.plpython3, postgresql_14.man.pltcl)
- postgresql_14.plperl (postgresql_14.plperl.dev, postgresql_14.plperl.doc, postgresql_14.plperl.jit, postgresql_14.plperl.lib, postgresql_14.plperl.man, postgresql_14.plperl.plperl, postgresql_14.plperl.plpython3, postgresql_14.plperl.pltcl)
- postgresql_14.plpython3 (postgresql_14.plpython3.dev, postgresql_14.plpython3.doc, postgresql_14.plpython3.jit, postgresql_14.plpython3.lib, postgresql_14.plpython3.man, postgresql_14.plpython3.plperl, postgresql_14.plpython3.plpython3, postgresql_14.plpython3.pltcl)
- postgresql_14.pltcl (postgresql_14.pltcl.dev, postgresql_14.pltcl.doc, postgresql_14.pltcl.jit, postgresql_14.pltcl.lib, postgresql_14.pltcl.man, postgresql_14.pltcl.plperl, postgresql_14.pltcl.plpython3, postgresql_14.pltcl.pltcl)
- postgresql_15
- postgresql_15.dev (postgresql_15.dev.dev, postgresql_15.dev.doc, postgresql_15.dev.jit, postgresql_15.dev.lib, postgresql_15.dev.man, postgresql_15.dev.plperl, postgresql_15.dev.plpython3, postgresql_15.dev.pltcl)
- postgresql_15.doc (postgresql_15.doc.dev, postgresql_15.doc.doc, postgresql_15.doc.jit, postgresql_15.doc.lib, postgresql_15.doc.man, postgresql_15.doc.plperl, postgresql_15.doc.plpython3, postgresql_15.doc.pltcl)
- postgresql_15.jit (postgresql_15.jit.dev, postgresql_15.jit.doc, postgresql_15.jit.jit, postgresql_15.jit.lib, postgresql_15.jit.man, postgresql_15.jit.plperl, postgresql_15.jit.plpython3, postgresql_15.jit.pltcl)
- postgresql_15.lib (postgresql_15.lib.dev, postgresql_15.lib.doc, postgresql_15.lib.jit, postgresql_15.lib.lib, postgresql_15.lib.man, postgresql_15.lib.plperl, postgresql_15.lib.plpython3, postgresql_15.lib.pltcl)
- postgresql_15.man (postgresql_15.man.dev, postgresql_15.man.doc, postgresql_15.man.jit, postgresql_15.man.lib, postgresql_15.man.man, postgresql_15.man.plperl, postgresql_15.man.plpython3, postgresql_15.man.pltcl)
- postgresql_15.plperl (postgresql_15.plperl.dev, postgresql_15.plperl.doc, postgresql_15.plperl.jit, postgresql_15.plperl.lib, postgresql_15.plperl.man, postgresql_15.plperl.plperl, postgresql_15.plperl.plpython3, postgresql_15.plperl.pltcl)
- postgresql_15.plpython3 (postgresql_15.plpython3.dev, postgresql_15.plpython3.doc, postgresql_15.plpython3.jit, postgresql_15.plpython3.lib, postgresql_15.plpython3.man, postgresql_15.plpython3.plperl, postgresql_15.plpython3.plpython3, postgresql_15.plpython3.pltcl)
- postgresql_15.pltcl (postgresql_15.pltcl.dev, postgresql_15.pltcl.doc, postgresql_15.pltcl.jit, postgresql_15.pltcl.lib, postgresql_15.pltcl.man, postgresql_15.pltcl.plperl, postgresql_15.pltcl.plpython3, postgresql_15.pltcl.pltcl)
- postgresql_16
- postgresql_16.dev (postgresql_16.dev.dev, postgresql_16.dev.doc, postgresql_16.dev.jit, postgresql_16.dev.lib, postgresql_16.dev.man, postgresql_16.dev.plperl, postgresql_16.dev.plpython3, postgresql_16.dev.pltcl)
- postgresql_16.doc (postgresql_16.doc.dev, postgresql_16.doc.doc, postgresql_16.doc.jit, postgresql_16.doc.lib, postgresql_16.doc.man, postgresql_16.doc.plperl, postgresql_16.doc.plpython3, postgresql_16.doc.pltcl)
- postgresql_16.jit (postgresql_16.jit.dev, postgresql_16.jit.doc, postgresql_16.jit.jit, postgresql_16.jit.lib, postgresql_16.jit.man, postgresql_16.jit.plperl, postgresql_16.jit.plpython3, postgresql_16.jit.pltcl)
- postgresql_16.lib (postgresql_16.lib.dev, postgresql_16.lib.doc, postgresql_16.lib.jit, postgresql_16.lib.lib, postgresql_16.lib.man, postgresql_16.lib.plperl, postgresql_16.lib.plpython3, postgresql_16.lib.pltcl)
- postgresql_16.man (postgresql_16.man.dev, postgresql_16.man.doc, postgresql_16.man.jit, postgresql_16.man.lib, postgresql_16.man.man, postgresql_16.man.plperl, postgresql_16.man.plpython3, postgresql_16.man.pltcl)
- postgresql_16.plperl (postgresql_16.plperl.dev, postgresql_16.plperl.doc, postgresql_16.plperl.jit, postgresql_16.plperl.lib, postgresql_16.plperl.man, postgresql_16.plperl.plperl, postgresql_16.plperl.plpython3, postgresql_16.plperl.pltcl)
- postgresql_16.plpython3 (postgresql_16.plpython3.dev, postgresql_16.plpython3.doc, postgresql_16.plpython3.jit, postgresql_16.plpython3.lib, postgresql_16.plpython3.man, postgresql_16.plpython3.plperl, postgresql_16.plpython3.plpython3, postgresql_16.plpython3.pltcl)
- postgresql_16.pltcl (postgresql_16.pltcl.dev, postgresql_16.pltcl.doc, postgresql_16.pltcl.jit, postgresql_16.pltcl.lib, postgresql_16.pltcl.man, postgresql_16.pltcl.plperl, postgresql_16.pltcl.plpython3, postgresql_16.pltcl.pltcl)
- postgresql_17
- postgresql_17.dev (postgresql_17.dev.dev, postgresql_17.dev.doc, postgresql_17.dev.jit, postgresql_17.dev.lib, postgresql_17.dev.man, postgresql_17.dev.plperl, postgresql_17.dev.plpython3, postgresql_17.dev.pltcl)
- postgresql_17.doc (postgresql_17.doc.dev, postgresql_17.doc.doc, postgresql_17.doc.jit, postgresql_17.doc.lib, postgresql_17.doc.man, postgresql_17.doc.plperl, postgresql_17.doc.plpython3, postgresql_17.doc.pltcl)
- postgresql_17.jit (postgresql_17.jit.dev, postgresql_17.jit.doc, postgresql_17.jit.jit, postgresql_17.jit.lib, postgresql_17.jit.man, postgresql_17.jit.plperl, postgresql_17.jit.plpython3, postgresql_17.jit.pltcl)
- postgresql_17.lib (postgresql_17.lib.dev, postgresql_17.lib.doc, postgresql_17.lib.jit, postgresql_17.lib.lib, postgresql_17.lib.man, postgresql_17.lib.plperl, postgresql_17.lib.plpython3, postgresql_17.lib.pltcl)
- postgresql_17.man (postgresql_17.man.dev, postgresql_17.man.doc, postgresql_17.man.jit, postgresql_17.man.lib, postgresql_17.man.man, postgresql_17.man.plperl, postgresql_17.man.plpython3, postgresql_17.man.pltcl)
- postgresql_17.plperl (postgresql_17.plperl.dev, postgresql_17.plperl.doc, postgresql_17.plperl.jit, postgresql_17.plperl.lib, postgresql_17.plperl.man, postgresql_17.plperl.plperl, postgresql_17.plperl.plpython3, postgresql_17.plperl.pltcl)
- postgresql_17.plpython3 (postgresql_17.plpython3.dev, postgresql_17.plpython3.doc, postgresql_17.plpython3.jit, postgresql_17.plpython3.lib, postgresql_17.plpython3.man, postgresql_17.plpython3.plperl, postgresql_17.plpython3.plpython3, postgresql_17.plpython3.pltcl)
- postgresql_17.pltcl (postgresql_17.pltcl.dev, postgresql_17.pltcl.doc, postgresql_17.pltcl.jit, postgresql_17.pltcl.lib, postgresql_17.pltcl.man, postgresql_17.pltcl.plperl, postgresql_17.pltcl.plpython3, postgresql_17.pltcl.pltcl)

---
### `aarch64-darwin`

  :white_check_mark: 45 packages built:

- postgresql_13
- postgresql_13.dev (postgresql_13.dev.dev, postgresql_13.dev.doc, postgresql_13.dev.jit, postgresql_13.dev.lib, postgresql_13.dev.man, postgresql_13.dev.plperl, postgresql_13.dev.plpython3, postgresql_13.dev.pltcl)
- postgresql_13.doc (postgresql_13.doc.dev, postgresql_13.doc.doc, postgresql_13.doc.jit, postgresql_13.doc.lib, postgresql_13.doc.man, postgresql_13.doc.plperl, postgresql_13.doc.plpython3, postgresql_13.doc.pltcl)
- postgresql_13.jit (postgresql_13.jit.dev, postgresql_13.jit.doc, postgresql_13.jit.jit, postgresql_13.jit.lib, postgresql_13.jit.man, postgresql_13.jit.plperl, postgresql_13.jit.plpython3, postgresql_13.jit.pltcl)
- postgresql_13.lib (postgresql_13.lib.dev, postgresql_13.lib.doc, postgresql_13.lib.jit, postgresql_13.lib.lib, postgresql_13.lib.man, postgresql_13.lib.plperl, postgresql_13.lib.plpython3, postgresql_13.lib.pltcl)
- postgresql_13.man (postgresql_13.man.dev, postgresql_13.man.doc, postgresql_13.man.jit, postgresql_13.man.lib, postgresql_13.man.man, postgresql_13.man.plperl, postgresql_13.man.plpython3, postgresql_13.man.pltcl)
- postgresql_13.plperl (postgresql_13.plperl.dev, postgresql_13.plperl.doc, postgresql_13.plperl.jit, postgresql_13.plperl.lib, postgresql_13.plperl.man, postgresql_13.plperl.plperl, postgresql_13.plperl.plpython3, postgresql_13.plperl.pltcl)
- postgresql_13.plpython3 (postgresql_13.plpython3.dev, postgresql_13.plpython3.doc, postgresql_13.plpython3.jit, postgresql_13.plpython3.lib, postgresql_13.plpython3.man, postgresql_13.plpython3.plperl, postgresql_13.plpython3.plpython3, postgresql_13.plpython3.pltcl)
- postgresql_13.pltcl (postgresql_13.pltcl.dev, postgresql_13.pltcl.doc, postgresql_13.pltcl.jit, postgresql_13.pltcl.lib, postgresql_13.pltcl.man, postgresql_13.pltcl.plperl, postgresql_13.pltcl.plpython3, postgresql_13.pltcl.pltcl)
- postgresql_14
- postgresql_14.dev (postgresql_14.dev.dev, postgresql_14.dev.doc, postgresql_14.dev.jit, postgresql_14.dev.lib, postgresql_14.dev.man, postgresql_14.dev.plperl, postgresql_14.dev.plpython3, postgresql_14.dev.pltcl)
- postgresql_14.doc (postgresql_14.doc.dev, postgresql_14.doc.doc, postgresql_14.doc.jit, postgresql_14.doc.lib, postgresql_14.doc.man, postgresql_14.doc.plperl, postgresql_14.doc.plpython3, postgresql_14.doc.pltcl)
- postgresql_14.jit (postgresql_14.jit.dev, postgresql_14.jit.doc, postgresql_14.jit.jit, postgresql_14.jit.lib, postgresql_14.jit.man, postgresql_14.jit.plperl, postgresql_14.jit.plpython3, postgresql_14.jit.pltcl)
- postgresql_14.lib (postgresql_14.lib.dev, postgresql_14.lib.doc, postgresql_14.lib.jit, postgresql_14.lib.lib, postgresql_14.lib.man, postgresql_14.lib.plperl, postgresql_14.lib.plpython3, postgresql_14.lib.pltcl)
- postgresql_14.man (postgresql_14.man.dev, postgresql_14.man.doc, postgresql_14.man.jit, postgresql_14.man.lib, postgresql_14.man.man, postgresql_14.man.plperl, postgresql_14.man.plpython3, postgresql_14.man.pltcl)
- postgresql_14.plperl (postgresql_14.plperl.dev, postgresql_14.plperl.doc, postgresql_14.plperl.jit, postgresql_14.plperl.lib, postgresql_14.plperl.man, postgresql_14.plperl.plperl, postgresql_14.plperl.plpython3, postgresql_14.plperl.pltcl)
- postgresql_14.plpython3 (postgresql_14.plpython3.dev, postgresql_14.plpython3.doc, postgresql_14.plpython3.jit, postgresql_14.plpython3.lib, postgresql_14.plpython3.man, postgresql_14.plpython3.plperl, postgresql_14.plpython3.plpython3, postgresql_14.plpython3.pltcl)
- postgresql_14.pltcl (postgresql_14.pltcl.dev, postgresql_14.pltcl.doc, postgresql_14.pltcl.jit, postgresql_14.pltcl.lib, postgresql_14.pltcl.man, postgresql_14.pltcl.plperl, postgresql_14.pltcl.plpython3, postgresql_14.pltcl.pltcl)
- postgresql_15
- postgresql_15.dev (postgresql_15.dev.dev, postgresql_15.dev.doc, postgresql_15.dev.jit, postgresql_15.dev.lib, postgresql_15.dev.man, postgresql_15.dev.plperl, postgresql_15.dev.plpython3, postgresql_15.dev.pltcl)
- postgresql_15.doc (postgresql_15.doc.dev, postgresql_15.doc.doc, postgresql_15.doc.jit, postgresql_15.doc.lib, postgresql_15.doc.man, postgresql_15.doc.plperl, postgresql_15.doc.plpython3, postgresql_15.doc.pltcl)
- postgresql_15.jit (postgresql_15.jit.dev, postgresql_15.jit.doc, postgresql_15.jit.jit, postgresql_15.jit.lib, postgresql_15.jit.man, postgresql_15.jit.plperl, postgresql_15.jit.plpython3, postgresql_15.jit.pltcl)
- postgresql_15.lib (postgresql_15.lib.dev, postgresql_15.lib.doc, postgresql_15.lib.jit, postgresql_15.lib.lib, postgresql_15.lib.man, postgresql_15.lib.plperl, postgresql_15.lib.plpython3, postgresql_15.lib.pltcl)
- postgresql_15.man (postgresql_15.man.dev, postgresql_15.man.doc, postgresql_15.man.jit, postgresql_15.man.lib, postgresql_15.man.man, postgresql_15.man.plperl, postgresql_15.man.plpython3, postgresql_15.man.pltcl)
- postgresql_15.plperl (postgresql_15.plperl.dev, postgresql_15.plperl.doc, postgresql_15.plperl.jit, postgresql_15.plperl.lib, postgresql_15.plperl.man, postgresql_15.plperl.plperl, postgresql_15.plperl.plpython3, postgresql_15.plperl.pltcl)
- postgresql_15.plpython3 (postgresql_15.plpython3.dev, postgresql_15.plpython3.doc, postgresql_15.plpython3.jit, postgresql_15.plpython3.lib, postgresql_15.plpython3.man, postgresql_15.plpython3.plperl, postgresql_15.plpython3.plpython3, postgresql_15.plpython3.pltcl)
- postgresql_15.pltcl (postgresql_15.pltcl.dev, postgresql_15.pltcl.doc, postgresql_15.pltcl.jit, postgresql_15.pltcl.lib, postgresql_15.pltcl.man, postgresql_15.pltcl.plperl, postgresql_15.pltcl.plpython3, postgresql_15.pltcl.pltcl)
- postgresql_16
- postgresql_16.dev (postgresql_16.dev.dev, postgresql_16.dev.doc, postgresql_16.dev.jit, postgresql_16.dev.lib, postgresql_16.dev.man, postgresql_16.dev.plperl, postgresql_16.dev.plpython3, postgresql_16.dev.pltcl)
- postgresql_16.doc (postgresql_16.doc.dev, postgresql_16.doc.doc, postgresql_16.doc.jit, postgresql_16.doc.lib, postgresql_16.doc.man, postgresql_16.doc.plperl, postgresql_16.doc.plpython3, postgresql_16.doc.pltcl)
- postgresql_16.jit (postgresql_16.jit.dev, postgresql_16.jit.doc, postgresql_16.jit.jit, postgresql_16.jit.lib, postgresql_16.jit.man, postgresql_16.jit.plperl, postgresql_16.jit.plpython3, postgresql_16.jit.pltcl)
- postgresql_16.lib (postgresql_16.lib.dev, postgresql_16.lib.doc, postgresql_16.lib.jit, postgresql_16.lib.lib, postgresql_16.lib.man, postgresql_16.lib.plperl, postgresql_16.lib.plpython3, postgresql_16.lib.pltcl)
- postgresql_16.man (postgresql_16.man.dev, postgresql_16.man.doc, postgresql_16.man.jit, postgresql_16.man.lib, postgresql_16.man.man, postgresql_16.man.plperl, postgresql_16.man.plpython3, postgresql_16.man.pltcl)
- postgresql_16.plperl (postgresql_16.plperl.dev, postgresql_16.plperl.doc, postgresql_16.plperl.jit, postgresql_16.plperl.lib, postgresql_16.plperl.man, postgresql_16.plperl.plperl, postgresql_16.plperl.plpython3, postgresql_16.plperl.pltcl)
- postgresql_16.plpython3 (postgresql_16.plpython3.dev, postgresql_16.plpython3.doc, postgresql_16.plpython3.jit, postgresql_16.plpython3.lib, postgresql_16.plpython3.man, postgresql_16.plpython3.plperl, postgresql_16.plpython3.plpython3, postgresql_16.plpython3.pltcl)
- postgresql_16.pltcl (postgresql_16.pltcl.dev, postgresql_16.pltcl.doc, postgresql_16.pltcl.jit, postgresql_16.pltcl.lib, postgresql_16.pltcl.man, postgresql_16.pltcl.plperl, postgresql_16.pltcl.plpython3, postgresql_16.pltcl.pltcl)
- postgresql_17
- postgresql_17.dev (postgresql_17.dev.dev, postgresql_17.dev.doc, postgresql_17.dev.jit, postgresql_17.dev.lib, postgresql_17.dev.man, postgresql_17.dev.plperl, postgresql_17.dev.plpython3, postgresql_17.dev.pltcl)
- postgresql_17.doc (postgresql_17.doc.dev, postgresql_17.doc.doc, postgresql_17.doc.jit, postgresql_17.doc.lib, postgresql_17.doc.man, postgresql_17.doc.plperl, postgresql_17.doc.plpython3, postgresql_17.doc.pltcl)
- postgresql_17.jit (postgresql_17.jit.dev, postgresql_17.jit.doc, postgresql_17.jit.jit, postgresql_17.jit.lib, postgresql_17.jit.man, postgresql_17.jit.plperl, postgresql_17.jit.plpython3, postgresql_17.jit.pltcl)
- postgresql_17.lib (postgresql_17.lib.dev, postgresql_17.lib.doc, postgresql_17.lib.jit, postgresql_17.lib.lib, postgresql_17.lib.man, postgresql_17.lib.plperl, postgresql_17.lib.plpython3, postgresql_17.lib.pltcl)
- postgresql_17.man (postgresql_17.man.dev, postgresql_17.man.doc, postgresql_17.man.jit, postgresql_17.man.lib, postgresql_17.man.man, postgresql_17.man.plperl, postgresql_17.man.plpython3, postgresql_17.man.pltcl)
- postgresql_17.plperl (postgresql_17.plperl.dev, postgresql_17.plperl.doc, postgresql_17.plperl.jit, postgresql_17.plperl.lib, postgresql_17.plperl.man, postgresql_17.plperl.plperl, postgresql_17.plperl.plpython3, postgresql_17.plperl.pltcl)
- postgresql_17.plpython3 (postgresql_17.plpython3.dev, postgresql_17.plpython3.doc, postgresql_17.plpython3.jit, postgresql_17.plpython3.lib, postgresql_17.plpython3.man, postgresql_17.plpython3.plperl, postgresql_17.plpython3.plpython3, postgresql_17.plpython3.pltcl)
- postgresql_17.pltcl (postgresql_17.pltcl.dev, postgresql_17.pltcl.doc, postgresql_17.pltcl.jit, postgresql_17.pltcl.lib, postgresql_17.pltcl.man, postgresql_17.pltcl.plperl, postgresql_17.pltcl.plpython3, postgresql_17.pltcl.pltcl)
