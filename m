From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchdata: disable test that times out on Darwin
Date: Sun, 30 Nov 2025 22:59:39 +0000
Message-ID: <465432.c3593756304@nixpkgs.nixlore.dev>
In-Reply-To: <465432@nixpkgs.nixlore.dev>
References: <465432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465432#issuecomment-3593756304
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465432`
Commit: `9f16d5ad7812ee5f58b8e0c524b3589714505519`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.torchdata
- python312Packages.torchdata.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchdata
- python313Packages.torchdata.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.torchdata
- python312Packages.torchdata.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchdata
- python313Packages.torchdata.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 4 packages built:

- python312Packages.torchdata
- python312Packages.torchdata.dist
- python313Packages.torchdata
- python313Packages.torchdata.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 4 packages built:

- python312Packages.torchdata
- python312Packages.torchdata.dist
- python313Packages.torchdata
- python313Packages.torchdata.dist
