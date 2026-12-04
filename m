From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casa packages: update and fix build
Date: Fri, 04 Dec 2026 00:57:28 +0000
Message-ID: <596804.c7397332807@nixpkgs.nixlore.dev>
In-Reply-To: <596804@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804#issuecomment-7397332807
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596804`
Commit: [`527512a760b06a0b66b9bb84c30772cc988da482`](https://github.com/NixOS/nixpkgs/commit/527512a760b06a0b66b9bb84c30772cc988da482) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/527512a760b06a0b66b9bb84c30772cc988da482..pull/596804/head))
Merge: [`cffccfd19f4c7d0a245b0fc552cb94c4254426b0`](https://github.com/NixOS/nixpkgs/commit/cffccfd19f4c7d0a245b0fc552cb94c4254426b0)

Triggered by @activexray (6305359)
Logs: https://github.com/activexray/nixpkgs-review-gha/actions/runs/47222179311/attempts/2

---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- python313Packages.casaconfig
- casacore
- casacpp
- python314Packages.casaconfig
- python313Packages.casatools
- python314Packages.casatools
- python313Packages.casatasks
- python314Packages.casatasks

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
