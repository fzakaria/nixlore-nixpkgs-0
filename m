From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] angr-management: 9.2.154 -> 10.0.4
Date: Sat, 03 Oct 2026 00:42:41 +0000
Message-ID: <554851.c5963740879@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851#issuecomment-5963740879
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554851 --tests`
Commit: `d1732d0081db23b882a60768275d69d6639cd6f6`

---
### `x86_64-linux`

  ⏩ 9 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.libbs
- python314Packages.libbs
- python314Packages.claripy
- python313Packages.unicorn-angr
- python314Packages.ailment
- python313Packages.claripy
- python314Packages.unicorn-angr
- unicorn-angr
- python313Packages.ailment

  ❌ 2 packages failed to build:

- angr-management
- angr-management.tests.smoke

  ✅ 2 tests built:

- python314Packages.angr.tests.smoke
- python313Packages.angr.tests.smoke

  ✅ 24 packages built:

- python313Packages.archinfo
- python313Packages.angr-data
- python314Packages.angr-data
- python314Packages.archinfo
- python314Packages.pyxdia
- python313Packages.pyxdia
- python314Packages.pypcode
- python313Packages.pypcode
- python314Packages.declib
- python313Packages.declib
- python314Packages.pyvex
- python314Packages.cle
- python313Packages.cle
- python313Packages.pyvex
- python314Packages.angr
- python314Packages.angrcli
- python313Packages.angr
- python314Packages.pyqodeng
- python313Packages.pyqodeng
- python313Packages.angrcli
- python313Packages.angrop
- python314Packages.binsync
- python314Packages.angrop
- python313Packages.binsync
