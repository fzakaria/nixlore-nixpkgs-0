From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] openssl: disable failing test on cross to musl
Date: Sun, 12 Oct 2025 15:29:19 +0000
Message-ID: <451291.c3394689899@nixpkgs.nixlore.dev>
In-Reply-To: <451291@nixpkgs.nixlore.dev>
References: <451291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451291#issuecomment-3394689899
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451291 --package pkgsStatic.openssl --package openssl`
Commit: `7500b79a6f47b74e6f48152d4bd585c8375327a3`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- openssl
- openssl.bin (openssl.bin.bin, openssl.bin.debug, openssl.bin.dev, openssl.bin.doc, openssl.bin.man)
- openssl.debug (openssl.debug.bin, openssl.debug.debug, openssl.debug.dev, openssl.debug.doc, openssl.debug.man)
- openssl.dev (openssl.dev.bin, openssl.dev.debug, openssl.dev.dev, openssl.dev.doc, openssl.dev.man)
- openssl.doc (openssl.doc.bin, openssl.doc.debug, openssl.doc.dev, openssl.doc.doc, openssl.doc.man)
- openssl.man (openssl.man.bin, openssl.man.debug, openssl.man.dev, openssl.man.doc, openssl.man.man)
- pkgsStatic.openssl
- pkgsStatic.openssl.bin (pkgsStatic.openssl.bin.bin, pkgsStatic.openssl.bin.debug, pkgsStatic.openssl.bin.dev, pkgsStatic.openssl.bin.doc, pkgsStatic.openssl.bin.etc, pkgsStatic.openssl.bin.man)
- pkgsStatic.openssl.debug (pkgsStatic.openssl.debug.bin, pkgsStatic.openssl.debug.debug, pkgsStatic.openssl.debug.dev, pkgsStatic.openssl.debug.doc, pkgsStatic.openssl.debug.etc, pkgsStatic.openssl.debug.man)
- pkgsStatic.openssl.dev (pkgsStatic.openssl.dev.bin, pkgsStatic.openssl.dev.debug, pkgsStatic.openssl.dev.dev, pkgsStatic.openssl.dev.doc, pkgsStatic.openssl.dev.etc, pkgsStatic.openssl.dev.man)
- pkgsStatic.openssl.doc (pkgsStatic.openssl.doc.bin, pkgsStatic.openssl.doc.debug, pkgsStatic.openssl.doc.dev, pkgsStatic.openssl.doc.doc, pkgsStatic.openssl.doc.etc, pkgsStatic.openssl.doc.man)
- pkgsStatic.openssl.etc (pkgsStatic.openssl.etc.bin, pkgsStatic.openssl.etc.debug, pkgsStatic.openssl.etc.dev, pkgsStatic.openssl.etc.doc, pkgsStatic.openssl.etc.etc, pkgsStatic.openssl.etc.man)
- pkgsStatic.openssl.man (pkgsStatic.openssl.man.bin, pkgsStatic.openssl.man.debug, pkgsStatic.openssl.man.dev, pkgsStatic.openssl.man.doc, pkgsStatic.openssl.man.etc, pkgsStatic.openssl.man.man)

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- openssl
- openssl.bin (openssl.bin.bin, openssl.bin.debug, openssl.bin.dev, openssl.bin.doc, openssl.bin.man)
- openssl.debug (openssl.debug.bin, openssl.debug.debug, openssl.debug.dev, openssl.debug.doc, openssl.debug.man)
- openssl.dev (openssl.dev.bin, openssl.dev.debug, openssl.dev.dev, openssl.dev.doc, openssl.dev.man)
- openssl.doc (openssl.doc.bin, openssl.doc.debug, openssl.doc.dev, openssl.doc.doc, openssl.doc.man)
- openssl.man (openssl.man.bin, openssl.man.debug, openssl.man.dev, openssl.man.doc, openssl.man.man)
- pkgsStatic.openssl
- pkgsStatic.openssl.bin (pkgsStatic.openssl.bin.bin, pkgsStatic.openssl.bin.debug, pkgsStatic.openssl.bin.dev, pkgsStatic.openssl.bin.doc, pkgsStatic.openssl.bin.etc, pkgsStatic.openssl.bin.man)
- pkgsStatic.openssl.debug (pkgsStatic.openssl.debug.bin, pkgsStatic.openssl.debug.debug, pkgsStatic.openssl.debug.dev, pkgsStatic.openssl.debug.doc, pkgsStatic.openssl.debug.etc, pkgsStatic.openssl.debug.man)
- pkgsStatic.openssl.dev (pkgsStatic.openssl.dev.bin, pkgsStatic.openssl.dev.debug, pkgsStatic.openssl.dev.dev, pkgsStatic.openssl.dev.doc, pkgsStatic.openssl.dev.etc, pkgsStatic.openssl.dev.man)
- pkgsStatic.openssl.doc (pkgsStatic.openssl.doc.bin, pkgsStatic.openssl.doc.debug, pkgsStatic.openssl.doc.dev, pkgsStatic.openssl.doc.doc, pkgsStatic.openssl.doc.etc, pkgsStatic.openssl.doc.man)
- pkgsStatic.openssl.etc (pkgsStatic.openssl.etc.bin, pkgsStatic.openssl.etc.debug, pkgsStatic.openssl.etc.dev, pkgsStatic.openssl.etc.doc, pkgsStatic.openssl.etc.etc, pkgsStatic.openssl.etc.man)
- pkgsStatic.openssl.man (pkgsStatic.openssl.man.bin, pkgsStatic.openssl.man.debug, pkgsStatic.openssl.man.dev, pkgsStatic.openssl.man.doc, pkgsStatic.openssl.man.etc, pkgsStatic.openssl.man.man)

---
### `aarch64-darwin`

  :white_check_mark: 11 packages built:

- openssl
- openssl.bin (openssl.bin.bin, openssl.bin.dev, openssl.bin.doc, openssl.bin.man)
- openssl.dev (openssl.dev.bin, openssl.dev.dev, openssl.dev.doc, openssl.dev.man)
- openssl.doc (openssl.doc.bin, openssl.doc.dev, openssl.doc.doc, openssl.doc.man)
- openssl.man (openssl.man.bin, openssl.man.dev, openssl.man.doc, openssl.man.man)
- pkgsStatic.openssl
- pkgsStatic.openssl.bin (pkgsStatic.openssl.bin.bin, pkgsStatic.openssl.bin.dev, pkgsStatic.openssl.bin.doc, pkgsStatic.openssl.bin.etc, pkgsStatic.openssl.bin.man)
- pkgsStatic.openssl.dev (pkgsStatic.openssl.dev.bin, pkgsStatic.openssl.dev.dev, pkgsStatic.openssl.dev.doc, pkgsStatic.openssl.dev.etc, pkgsStatic.openssl.dev.man)
- pkgsStatic.openssl.doc (pkgsStatic.openssl.doc.bin, pkgsStatic.openssl.doc.dev, pkgsStatic.openssl.doc.doc, pkgsStatic.openssl.doc.etc, pkgsStatic.openssl.doc.man)
- pkgsStatic.openssl.etc (pkgsStatic.openssl.etc.bin, pkgsStatic.openssl.etc.dev, pkgsStatic.openssl.etc.doc, pkgsStatic.openssl.etc.etc, pkgsStatic.openssl.etc.man)
- pkgsStatic.openssl.man (pkgsStatic.openssl.man.bin, pkgsStatic.openssl.man.dev, pkgsStatic.openssl.man.doc, pkgsStatic.openssl.man.etc, pkgsStatic.openssl.man.man)
