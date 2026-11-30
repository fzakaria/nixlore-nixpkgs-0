From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 12.1 -> 12.2
Date: Mon, 30 Nov 2026 14:04:16 +0000
Message-ID: <595328.c7280787924@nixpkgs.nixlore.dev>
In-Reply-To: <595328@nixpkgs.nixlore.dev>
References: <595328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595328#issuecomment-7280787924
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 595328`
Commit: [`4f879cb8ab899fc0348d311a4f0e0f4b7390e576`](https://github.com/NixOS/nixpkgs/commit/4f879cb8ab899fc0348d311a4f0e0f4b7390e576) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f879cb8ab899fc0348d311a4f0e0f4b7390e576..pull/595328/head))
Merge: [`99ac42204ac1b49795929b44f574fc457be35ad8`](https://github.com/NixOS/nixpkgs/commit/99ac42204ac1b49795929b44f574fc457be35ad8)

Triggered by @karstx (498906)
Logs: https://github.com/karstx/nixpkgs-review-gha/actions/runs/46383933997/attempts/1

---
### `x86_64-linux`
:x: 1 package still failing to build (also failed on master):

- librelane
:white_check_mark: 26 packages built:

- fusesoc
- glasgow
- mcy
- cynthion
- openroad
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.edalize
- python313Packages.luna-soc
- python313Packages.yosys
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python313Packages.luna-usb
- python314Packages.amaranth-soc
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- sv-lang
- python314Packages.cynthion
- yosys-ghdl
- python313Packages.cynthion
- yosys-bluespec

---
### `aarch64-linux`
:x: 1 package still failing to build (also failed on master):

- librelane
:white_check_mark: 26 packages built:

- fusesoc
- glasgow
- mcy
- cynthion
- openroad
- python313Packages.amaranth
- python313Packages.amaranth-soc
- python313Packages.amaranth-boards
- python313Packages.edalize
- python313Packages.luna-soc
- python313Packages.luna-usb
- python313Packages.yosys
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- sv-lang
- python314Packages.cynthion
- yosys-ghdl
- python313Packages.cynthion
- yosys-bluespec

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- librelane
:white_check_mark: 26 packages built:

- cynthion
- fusesoc
- glasgow
- mcy
- openroad
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cynthion
- python313Packages.edalize
- python313Packages.luna-soc
- python313Packages.luna-usb
- python313Packages.yosys
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cynthion
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- sv-lang
- yosys-bluespec
- yosys-ghdl
