From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Wed, 18 Mar 2026 11:43:21 +0000
Message-ID: <481765.c4081852666@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-4081852666
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481765 -p gnulib -p gnutls -p findutils -p coreutils -p gss`
Commit: [`efb792de48f15c951a7b3075f46eb1b82aca5118`](https://github.com/NixOS/nixpkgs/commit/efb792de48f15c951a7b3075f46eb1b82aca5118) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efb792de48f15c951a7b3075f46eb1b82aca5118..pull/481765/head))
Merge: [`b9ce9a7820820322f98263d58f2a087c91b1bc0b`](https://github.com/NixOS/nixpkgs/commit/b9ce9a7820820322f98263d58f2a087c91b1bc0b)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/22640544198

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- coreutils
- coreutils.debug (coreutils.debug.debug, coreutils.debug.info)
- coreutils.info (coreutils.info.debug, coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)
- gss

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- coreutils
- coreutils.debug (coreutils.debug.debug, coreutils.debug.info)
- coreutils.info (coreutils.info.debug, coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)
- gss

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- coreutils
- coreutils.info (coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)
- gss

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- coreutils
- coreutils.info (coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)
- gss
