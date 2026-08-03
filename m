From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mfusepy: fix build with setuptools 83
Date: Mon, 03 Aug 2026 10:13:57 +0000
Message-ID: <547174.c5165061809@nixpkgs.nixlore.dev>
In-Reply-To: <547174@nixpkgs.nixlore.dev>
References: <547174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547174#issuecomment-5165061809
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547174`
Commit: [`4377d54226f39dc22e03e75eb2ab9b46ef13b18b`](https://github.com/NixOS/nixpkgs/commit/4377d54226f39dc22e03e75eb2ab9b46ef13b18b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4377d54226f39dc22e03e75eb2ab9b46ef13b18b..pull/547174/head))
Merge: [`6731d54259a89816a90c7ec6dae534d8eadcd7ea`](https://github.com/NixOS/nixpkgs/commit/6731d54259a89816a90c7ec6dae534d8eadcd7ea)

Triggered by @BatteredBunny (52951851)
Logs: https://github.com/BatteredBunny/nixpkgs-review-gha/actions/runs/30804332506/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- python313Packages.ratarmount
- python314Packages.ratarmount
- ratarmount
:white_check_mark: 3 packages built:

- mpy-utils
- python313Packages.mfusepy
- python314Packages.mfusepy

---
### `aarch64-linux`
:x: 3 packages failed to build:

- python313Packages.ratarmount
- python314Packages.ratarmount
- ratarmount
:white_check_mark: 3 packages built:

- mpy-utils
- python313Packages.mfusepy
- python314Packages.mfusepy

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- python313Packages.ratarmount
- python314Packages.ratarmount
- ratarmount
:white_check_mark: 3 packages built:

- mpy-utils
- python313Packages.mfusepy
- python314Packages.mfusepy
