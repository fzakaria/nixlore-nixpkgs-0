From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] tzdata: 2026a -> 2026b
Date: Sat, 25 Apr 2026 22:50:53 +0000
Message-ID: <513363.c4320746977@nixpkgs.nixlore.dev>
In-Reply-To: <513363@nixpkgs.nixlore.dev>
References: <513363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513363#issuecomment-4320746977
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513363 --checkout commit --package tzdata.passthru.tests --package tzdata`
Commit: `7900c8248c9de3cda0b90486b1a5a073589048e5`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- tzdata
- tzdata.bin (tzdata.bin.bin, tzdata.bin.dev, tzdata.bin.man)
- tzdata.dev (tzdata.dev.bin, tzdata.dev.dev, tzdata.dev.man)
- tzdata.man (tzdata.man.bin, tzdata.man.dev, tzdata.man.man)
- tzdata.passthru.tests
- tzdata.passthru.tests.debug (tzdata.passthru.tests.debug.debug, tzdata.passthru.tests.debug.dev, tzdata.passthru.tests.debug.doc, tzdata.passthru.tests.debug.jit, tzdata.passthru.tests.debug.lib, tzdata.passthru.tests.debug.man, tzdata.passthru.tests.debug.plperl, tzdata.passthru.tests.debug.plpython3, tzdata.passthru.tests.debug.pltcl)
- tzdata.passthru.tests.dev (tzdata.passthru.tests.dev.debug, tzdata.passthru.tests.dev.dev, tzdata.passthru.tests.dev.doc, tzdata.passthru.tests.dev.jit, tzdata.passthru.tests.dev.lib, tzdata.passthru.tests.dev.man, tzdata.passthru.tests.dev.plperl, tzdata.passthru.tests.dev.plpython3, tzdata.passthru.tests.dev.pltcl)
- tzdata.passthru.tests.doc (tzdata.passthru.tests.doc.debug, tzdata.passthru.tests.doc.dev, tzdata.passthru.tests.doc.doc, tzdata.passthru.tests.doc.jit, tzdata.passthru.tests.doc.lib, tzdata.passthru.tests.doc.man, tzdata.passthru.tests.doc.plperl, tzdata.passthru.tests.doc.plpython3, tzdata.passthru.tests.doc.pltcl)
- tzdata.passthru.tests.jit (tzdata.passthru.tests.jit.debug, tzdata.passthru.tests.jit.dev, tzdata.passthru.tests.jit.doc, tzdata.passthru.tests.jit.jit, tzdata.passthru.tests.jit.lib, tzdata.passthru.tests.jit.man, tzdata.passthru.tests.jit.plperl, tzdata.passthru.tests.jit.plpython3, tzdata.passthru.tests.jit.pltcl)
- tzdata.passthru.tests.lib (tzdata.passthru.tests.lib.debug, tzdata.passthru.tests.lib.dev, tzdata.passthru.tests.lib.doc, tzdata.passthru.tests.lib.jit, tzdata.passthru.tests.lib.lib, tzdata.passthru.tests.lib.man, tzdata.passthru.tests.lib.plperl, tzdata.passthru.tests.lib.plpython3, tzdata.passthru.tests.lib.pltcl)
- tzdata.passthru.tests.man (tzdata.passthru.tests.man.debug, tzdata.passthru.tests.man.dev, tzdata.passthru.tests.man.doc, tzdata.passthru.tests.man.jit, tzdata.passthru.tests.man.lib, tzdata.passthru.tests.man.man, tzdata.passthru.tests.man.plperl, tzdata.passthru.tests.man.plpython3, tzdata.passthru.tests.man.pltcl)
- tzdata.passthru.tests.plperl (tzdata.passthru.tests.plperl.debug, tzdata.passthru.tests.plperl.dev, tzdata.passthru.tests.plperl.doc, tzdata.passthru.tests.plperl.jit, tzdata.passthru.tests.plperl.lib, tzdata.passthru.tests.plperl.man, tzdata.passthru.tests.plperl.plperl, tzdata.passthru.tests.plperl.plpython3, tzdata.passthru.tests.plperl.pltcl)
- tzdata.passthru.tests.plpython3 (tzdata.passthru.tests.plpython3.debug, tzdata.passthru.tests.plpython3.dev, tzdata.passthru.tests.plpython3.doc, tzdata.passthru.tests.plpython3.jit, tzdata.passthru.tests.plpython3.lib, tzdata.passthru.tests.plpython3.man, tzdata.passthru.tests.plpython3.plperl, tzdata.passthru.tests.plpython3.plpython3, tzdata.passthru.tests.plpython3.pltcl)
- tzdata.passthru.tests.pltcl (tzdata.passthru.tests.pltcl.debug, tzdata.passthru.tests.pltcl.dev, tzdata.passthru.tests.pltcl.doc, tzdata.passthru.tests.pltcl.jit, tzdata.passthru.tests.pltcl.lib, tzdata.passthru.tests.pltcl.man, tzdata.passthru.tests.pltcl.plperl, tzdata.passthru.tests.pltcl.plpython3, tzdata.passthru.tests.pltcl.pltcl)

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- tzdata
- tzdata.bin (tzdata.bin.bin, tzdata.bin.dev, tzdata.bin.man)
- tzdata.dev (tzdata.dev.bin, tzdata.dev.dev, tzdata.dev.man)
- tzdata.man (tzdata.man.bin, tzdata.man.dev, tzdata.man.man)
- tzdata.passthru.tests
- tzdata.passthru.tests.debug (tzdata.passthru.tests.debug.debug, tzdata.passthru.tests.debug.dev, tzdata.passthru.tests.debug.doc, tzdata.passthru.tests.debug.jit, tzdata.passthru.tests.debug.lib, tzdata.passthru.tests.debug.man, tzdata.passthru.tests.debug.plperl, tzdata.passthru.tests.debug.plpython3, tzdata.passthru.tests.debug.pltcl)
- tzdata.passthru.tests.dev (tzdata.passthru.tests.dev.debug, tzdata.passthru.tests.dev.dev, tzdata.passthru.tests.dev.doc, tzdata.passthru.tests.dev.jit, tzdata.passthru.tests.dev.lib, tzdata.passthru.tests.dev.man, tzdata.passthru.tests.dev.plperl, tzdata.passthru.tests.dev.plpython3, tzdata.passthru.tests.dev.pltcl)
- tzdata.passthru.tests.doc (tzdata.passthru.tests.doc.debug, tzdata.passthru.tests.doc.dev, tzdata.passthru.tests.doc.doc, tzdata.passthru.tests.doc.jit, tzdata.passthru.tests.doc.lib, tzdata.passthru.tests.doc.man, tzdata.passthru.tests.doc.plperl, tzdata.passthru.tests.doc.plpython3, tzdata.passthru.tests.doc.pltcl)
- tzdata.passthru.tests.jit (tzdata.passthru.tests.jit.debug, tzdata.passthru.tests.jit.dev, tzdata.passthru.tests.jit.doc, tzdata.passthru.tests.jit.jit, tzdata.passthru.tests.jit.lib, tzdata.passthru.tests.jit.man, tzdata.passthru.tests.jit.plperl, tzdata.passthru.tests.jit.plpython3, tzdata.passthru.tests.jit.pltcl)
- tzdata.passthru.tests.lib (tzdata.passthru.tests.lib.debug, tzdata.passthru.tests.lib.dev, tzdata.passthru.tests.lib.doc, tzdata.passthru.tests.lib.jit, tzdata.passthru.tests.lib.lib, tzdata.passthru.tests.lib.man, tzdata.passthru.tests.lib.plperl, tzdata.passthru.tests.lib.plpython3, tzdata.passthru.tests.lib.pltcl)
- tzdata.passthru.tests.man (tzdata.passthru.tests.man.debug, tzdata.passthru.tests.man.dev, tzdata.passthru.tests.man.doc, tzdata.passthru.tests.man.jit, tzdata.passthru.tests.man.lib, tzdata.passthru.tests.man.man, tzdata.passthru.tests.man.plperl, tzdata.passthru.tests.man.plpython3, tzdata.passthru.tests.man.pltcl)
- tzdata.passthru.tests.plperl (tzdata.passthru.tests.plperl.debug, tzdata.passthru.tests.plperl.dev, tzdata.passthru.tests.plperl.doc, tzdata.passthru.tests.plperl.jit, tzdata.passthru.tests.plperl.lib, tzdata.passthru.tests.plperl.man, tzdata.passthru.tests.plperl.plperl, tzdata.passthru.tests.plperl.plpython3, tzdata.passthru.tests.plperl.pltcl)
- tzdata.passthru.tests.plpython3 (tzdata.passthru.tests.plpython3.debug, tzdata.passthru.tests.plpython3.dev, tzdata.passthru.tests.plpython3.doc, tzdata.passthru.tests.plpython3.jit, tzdata.passthru.tests.plpython3.lib, tzdata.passthru.tests.plpython3.man, tzdata.passthru.tests.plpython3.plperl, tzdata.passthru.tests.plpython3.plpython3, tzdata.passthru.tests.plpython3.pltcl)
- tzdata.passthru.tests.pltcl (tzdata.passthru.tests.pltcl.debug, tzdata.passthru.tests.pltcl.dev, tzdata.passthru.tests.pltcl.doc, tzdata.passthru.tests.pltcl.jit, tzdata.passthru.tests.pltcl.lib, tzdata.passthru.tests.pltcl.man, tzdata.passthru.tests.pltcl.plperl, tzdata.passthru.tests.pltcl.plpython3, tzdata.passthru.tests.pltcl.pltcl)

---
### `aarch64-darwin`

  :white_check_mark: 13 packages built:

- tzdata
- tzdata.bin (tzdata.bin.bin, tzdata.bin.dev, tzdata.bin.man)
- tzdata.dev (tzdata.dev.bin, tzdata.dev.dev, tzdata.dev.man)
- tzdata.man (tzdata.man.bin, tzdata.man.dev, tzdata.man.man)
- tzdata.passthru.tests
- tzdata.passthru.tests.dev (tzdata.passthru.tests.dev.dev, tzdata.passthru.tests.dev.doc, tzdata.passthru.tests.dev.jit, tzdata.passthru.tests.dev.lib, tzdata.passthru.tests.dev.man, tzdata.passthru.tests.dev.plperl, tzdata.passthru.tests.dev.plpython3, tzdata.passthru.tests.dev.pltcl)
- tzdata.passthru.tests.doc (tzdata.passthru.tests.doc.dev, tzdata.passthru.tests.doc.doc, tzdata.passthru.tests.doc.jit, tzdata.passthru.tests.doc.lib, tzdata.passthru.tests.doc.man, tzdata.passthru.tests.doc.plperl, tzdata.passthru.tests.doc.plpython3, tzdata.passthru.tests.doc.pltcl)
- tzdata.passthru.tests.jit (tzdata.passthru.tests.jit.dev, tzdata.passthru.tests.jit.doc, tzdata.passthru.tests.jit.jit, tzdata.passthru.tests.jit.lib, tzdata.passthru.tests.jit.man, tzdata.passthru.tests.jit.plperl, tzdata.passthru.tests.jit.plpython3, tzdata.passthru.tests.jit.pltcl)
- tzdata.passthru.tests.lib (tzdata.passthru.tests.lib.dev, tzdata.passthru.tests.lib.doc, tzdata.passthru.tests.lib.jit, tzdata.passthru.tests.lib.lib, tzdata.passthru.tests.lib.man, tzdata.passthru.tests.lib.plperl, tzdata.passthru.tests.lib.plpython3, tzdata.passthru.tests.lib.pltcl)
- tzdata.passthru.tests.man (tzdata.passthru.tests.man.dev, tzdata.passthru.tests.man.doc, tzdata.passthru.tests.man.jit, tzdata.passthru.tests.man.lib, tzdata.passthru.tests.man.man, tzdata.passthru.tests.man.plperl, tzdata.passthru.tests.man.plpython3, tzdata.passthru.tests.man.pltcl)
- tzdata.passthru.tests.plperl (tzdata.passthru.tests.plperl.dev, tzdata.passthru.tests.plperl.doc, tzdata.passthru.tests.plperl.jit, tzdata.passthru.tests.plperl.lib, tzdata.passthru.tests.plperl.man, tzdata.passthru.tests.plperl.plperl, tzdata.passthru.tests.plperl.plpython3, tzdata.passthru.tests.plperl.pltcl)
- tzdata.passthru.tests.plpython3 (tzdata.passthru.tests.plpython3.dev, tzdata.passthru.tests.plpython3.doc, tzdata.passthru.tests.plpython3.jit, tzdata.passthru.tests.plpython3.lib, tzdata.passthru.tests.plpython3.man, tzdata.passthru.tests.plpython3.plperl, tzdata.passthru.tests.plpython3.plpython3, tzdata.passthru.tests.plpython3.pltcl)
- tzdata.passthru.tests.pltcl (tzdata.passthru.tests.pltcl.dev, tzdata.passthru.tests.pltcl.doc, tzdata.passthru.tests.pltcl.jit, tzdata.passthru.tests.pltcl.lib, tzdata.passthru.tests.pltcl.man, tzdata.passthru.tests.pltcl.plperl, tzdata.passthru.tests.pltcl.plpython3, tzdata.passthru.tests.pltcl.pltcl)
