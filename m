From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casa packages: update and fix build
Date: Thu, 03 Dec 2026 20:33:51 +0000
Message-ID: <596804.c7391435085@nixpkgs.nixlore.dev>
In-Reply-To: <596804@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804#issuecomment-7391435085
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596804`
Commit: [`814d9bd41d2a791238cff717347231142cd017b9`](https://github.com/NixOS/nixpkgs/commit/814d9bd41d2a791238cff717347231142cd017b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/814d9bd41d2a791238cff717347231142cd017b9..pull/596804/head))
Merge: [`d8c6ea1f38b96e4cdbde15cb8026bfa81910da2c`](https://github.com/NixOS/nixpkgs/commit/d8c6ea1f38b96e4cdbde15cb8026bfa81910da2c)

Triggered by @activexray (6305359)
Logs: https://github.com/activexray/nixpkgs-review-gha/actions/runs/46971945123/attempts/4

---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- python313Packages.casaconfig
- casacore
- casacpp
- python314Packages.casaconfig
- python313Packages.casatools
- python314Packages.casatools
- python314Packages.casatasks
- python313Packages.casatasks

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- python313Packages.casaconfig
- casacore
- casacpp
- python314Packages.casaconfig
- python313Packages.casatools
- python314Packages.casatools
- python314Packages.casatasks
- python313Packages.casatasks

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools
:white_check_mark: 4 packages built:

- casacore
- casacpp
- python313Packages.casaconfig
- python314Packages.casaconfig
