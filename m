From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sby: 0.69 -> 0.70
Date: Wed, 14 Oct 2026 22:31:23 +0000
Message-ID: <574148.c6179974474@nixpkgs.nixlore.dev>
In-Reply-To: <574148@nixpkgs.nixlore.dev>
References: <574148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574148#issuecomment-6179974474
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 574148`
Commit: [`1950e6e677644adc5d40c973b7170ee9c1d6e6de`](https://github.com/NixOS/nixpkgs/commit/1950e6e677644adc5d40c973b7170ee9c1d6e6de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1950e6e677644adc5d40c973b7170ee9c1d6e6de..pull/574148/head))
Merge: [`e47184c18ee61891f62a73eebb5c6179d9e9014e`](https://github.com/NixOS/nixpkgs/commit/e47184c18ee61891f62a73eebb5c6179d9e9014e)

Triggered by @carlossless (498906)
Logs: https://github.com/carlossless/nixpkgs-review-gha/actions/runs/38639519394/attempts/1

---
### `x86_64-linux`
:white_check_mark: 15 packages built:

- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- glasgow
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python313Packages.cynthion
- cynthion
- python314Packages.luna-usb
- sby
- python314Packages.luna-soc
- python314Packages.cynthion

---
### `aarch64-linux`
:white_check_mark: 15 packages built:

- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- glasgow
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- cynthion
- python314Packages.amaranth-soc
- python314Packages.amaranth-boards
- python314Packages.luna-soc
- python314Packages.luna-usb
- sby
- python313Packages.cynthion
- python314Packages.cynthion

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- python313Packages.cynthion
:white_check_mark: 14 packages built:

- cynthion
- glasgow
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cynthion
- python314Packages.luna-soc
- python314Packages.luna-usb
- sby
