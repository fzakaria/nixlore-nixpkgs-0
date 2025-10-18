From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shark: fix build with cmake-4
Date: Sat, 18 Oct 2025 19:19:30 +0000
Message-ID: <453157.c3418753818@nixpkgs.nixlore.dev>
In-Reply-To: <453157@nixpkgs.nixlore.dev>
References: <453157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453157#issuecomment-3418753818
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453157`
Commit: [`2c3348d7f44875b7e06032651ea575806745d044`](https://github.com/NixOS/nixpkgs/commit/2c3348d7f44875b7e06032651ea575806745d044) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c3348d7f44875b7e06032651ea575806745d044..pull/453157/head))
Merge: [`c165b36afd53d120045c434bc3e594019b17f71f`](https://github.com/NixOS/nixpkgs/commit/c165b36afd53d120045c434bc3e594019b17f71f)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18619617791

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- otb
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

  :white_check_mark: 1 package built:

- shark

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- otb
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

  :white_check_mark: 1 package built:

- shark

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shark

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shark
