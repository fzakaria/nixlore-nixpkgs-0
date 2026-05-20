From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrootd: 5.9.1 -> 6.0.2
Date: Wed, 20 May 2026 12:19:38 +0000
Message-ID: <522198.c4498316203@nixpkgs.nixlore.dev>
In-Reply-To: <522198@nixpkgs.nixlore.dev>
References: <522198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522198#issuecomment-4498316203
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522198 -p xrootd -p python312Packages.xrootd -p python313Packages.xrootd -p python314Packages.xrootd -p gfal2 -p gfal2-util -a xrootd.tests -a gfal2.tests -a gfal2-util.tests`
Commit: [`a9325bb417b208580605804c9015f08838452024`](https://github.com/NixOS/nixpkgs/commit/a9325bb417b208580605804c9015f08838452024) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9325bb417b208580605804c9015f08838452024..pull/522198/head))
Merge: [`e953b9cc7e63e37ec9549348ff3d7423edef52d7`](https://github.com/NixOS/nixpkgs/commit/e953b9cc7e63e37ec9549348ff3d7423edef52d7)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/26160866185

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- gfal2
- gfal2-util
- gfal2-util.dist (gfal2-util.dist.dist)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-dcap
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-mock
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python312Packages.xrootd
- python312Packages.xrootd.dist (python312Packages.xrootd.dist.dist)
- python313Packages.xrootd
- python313Packages.xrootd.dist (python313Packages.xrootd.dist.dist)
- python314Packages.xrootd
- python314Packages.xrootd.dist (python314Packages.xrootd.dist.dist)
- xrootd
- xrootd.bin (xrootd.bin.bin, xrootd.bin.dev, xrootd.bin.etc, xrootd.bin.man)
- xrootd.dev (xrootd.dev.bin, xrootd.dev.dev, xrootd.dev.etc, xrootd.dev.man)
- xrootd.etc (xrootd.etc.bin, xrootd.etc.dev, xrootd.etc.etc, xrootd.etc.man)
- xrootd.man (xrootd.man.bin, xrootd.man.dev, xrootd.man.etc, xrootd.man.man)
- xrootd.tests.test-xrdcp

---
### `aarch64-linux`

  :white_check_mark: 25 packages built:

- gfal2
- gfal2-util
- gfal2-util.dist (gfal2-util.dist.dist)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-dcap
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-mock
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python312Packages.xrootd
- python312Packages.xrootd.dist (python312Packages.xrootd.dist.dist)
- python313Packages.xrootd
- python313Packages.xrootd.dist (python313Packages.xrootd.dist.dist)
- python314Packages.xrootd
- python314Packages.xrootd.dist (python314Packages.xrootd.dist.dist)
- xrootd
- xrootd.bin (xrootd.bin.bin, xrootd.bin.dev, xrootd.bin.etc, xrootd.bin.man)
- xrootd.dev (xrootd.dev.bin, xrootd.dev.dev, xrootd.dev.etc, xrootd.dev.man)
- xrootd.etc (xrootd.etc.bin, xrootd.etc.dev, xrootd.etc.etc, xrootd.etc.man)
- xrootd.man (xrootd.man.bin, xrootd.man.dev, xrootd.man.etc, xrootd.man.man)
- xrootd.tests.test-xrdcp

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 23 packages built:

- gfal2
- gfal2-util
- gfal2-util.dist (gfal2-util.dist.dist)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python312Packages.xrootd
- python312Packages.xrootd.dist (python312Packages.xrootd.dist.dist)
- python313Packages.xrootd
- python313Packages.xrootd.dist (python313Packages.xrootd.dist.dist)
- python314Packages.xrootd
- python314Packages.xrootd.dist (python314Packages.xrootd.dist.dist)
- xrootd
- xrootd.bin (xrootd.bin.bin, xrootd.bin.dev, xrootd.bin.etc, xrootd.bin.man)
- xrootd.dev (xrootd.dev.bin, xrootd.dev.dev, xrootd.dev.etc, xrootd.dev.man)
- xrootd.etc (xrootd.etc.bin, xrootd.etc.dev, xrootd.etc.etc, xrootd.etc.man)
- xrootd.man (xrootd.man.bin, xrootd.man.dev, xrootd.man.etc, xrootd.man.man)
- xrootd.tests.test-xrdcp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 23 packages built:

- gfal2
- gfal2-util
- gfal2-util.dist (gfal2-util.dist.dist)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python312Packages.xrootd
- python312Packages.xrootd.dist (python312Packages.xrootd.dist.dist)
- python313Packages.xrootd
- python313Packages.xrootd.dist (python313Packages.xrootd.dist.dist)
- python314Packages.xrootd
- python314Packages.xrootd.dist (python314Packages.xrootd.dist.dist)
- xrootd
- xrootd.bin (xrootd.bin.bin, xrootd.bin.dev, xrootd.bin.etc, xrootd.bin.man)
- xrootd.dev (xrootd.dev.bin, xrootd.dev.dev, xrootd.dev.etc, xrootd.dev.man)
- xrootd.etc (xrootd.etc.bin, xrootd.etc.dev, xrootd.etc.etc, xrootd.etc.man)
- xrootd.man (xrootd.man.bin, xrootd.man.dev, xrootd.man.etc, xrootd.man.man)
- xrootd.tests.test-xrdcp
