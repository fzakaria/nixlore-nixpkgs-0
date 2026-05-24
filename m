From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.10.2 -> 4.16.0
Date: Sun, 24 May 2026 17:53:49 +0000
Message-ID: <514199.c4529534111@nixpkgs.nixlore.dev>
In-Reply-To: <514199@nixpkgs.nixlore.dev>
References: <514199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514199#issuecomment-4529534111
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the large packages, I can only run the full nixpkgs-review on the nix-community ARM builder. But also added a report for other platforms, but I only checked `python3Packages.cyclopts`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514199 --package python314Packages.cyclopts --package python313Packages.cyclopts`
Commit: `fd8f24d2b71527eaae4d4d16efc480fe959a63ff`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.cyclopts
- python314Packages.cyclopts

---
### `aarch64-linux`

  :white_check_mark: 21 packages built:

- ark-pixel-font
- connect-box
- gh-cherry-pick
- ha-mcp
- mcp-nixos
- oterm
- past-time
- prefect (python313Packages.prefect)
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.pykrige
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.pykrige
- python314Packages.pyvista

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.cyclopts
- python314Packages.cyclopts

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.cyclopts
- python314Packages.cyclopts
