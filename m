From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch-geometric: skip failing tests on python>=3.14
Date: Mon, 19 Jan 2026 10:06:22 +0000
Message-ID: <481585.c3767488529@nixpkgs.nixlore.dev>
In-Reply-To: <481585@nixpkgs.nixlore.dev>
References: <481585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481585#issuecomment-3767488529
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481585`
Commit: `810209c2176416a6718e6bf7dc2f460eefce01b3`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.torch-geometric
- python314Packages.torch-geometric.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.torch-geometric
- python314Packages.torch-geometric.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python314Packages.compressai
- python314Packages.compressai.dist

  :white_check_mark: 2 packages built:

- python314Packages.torch-geometric
- python314Packages.torch-geometric.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.torch-geometric
- python314Packages.torch-geometric.dist
