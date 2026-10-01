From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 11.0 -> 12.0
Date: Thu, 01 Oct 2026 00:27:08 +0000
Message-ID: <568778.c5922216554@nixpkgs.nixlore.dev>
In-Reply-To: <568778@nixpkgs.nixlore.dev>
References: <568778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568778#issuecomment-5922216554
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568778`
Commit: [`465e62e6d08e7d57eb062309dc8e6586e05b444d`](https://github.com/NixOS/nixpkgs/commit/465e62e6d08e7d57eb062309dc8e6586e05b444d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/465e62e6d08e7d57eb062309dc8e6586e05b444d..pull/568778/head))
Merge: [`c0e2adc1bb751d336e87f543235c29edc3b54dfd`](https://github.com/NixOS/nixpkgs/commit/c0e2adc1bb751d336e87f543235c29edc3b54dfd)

Triggered by @carlossless (498906)
Logs: https://github.com/carlossless/nixpkgs-review-gha/actions/runs/36776091382/attempts/1

---
### `x86_64-linux`
:x: 3 packages still failing to build (also failed on master):

- fusesoc
- openroad
- librelane
:white_check_mark: 24 packages built:

- glasgow
- mcy
- cynthion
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
- python313Packages.cynthion
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- sv-lang
- python314Packages.cynthion
- yosys-ghdl
- yosys-bluespec

---
### `aarch64-linux`
:x: 3 packages still failing to build (also failed on master):

- fusesoc
- openroad
- librelane
:white_check_mark: 24 packages built:

- glasgow
- mcy
- cynthion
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
- python313Packages.cynthion
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- sv-lang
- python314Packages.cynthion
- yosys-ghdl
- yosys-bluespec

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- openroad
:white_check_mark: 25 packages built:

- cynthion
- fusesoc
- glasgow
- mcy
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
