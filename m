From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cutlass: 4.5.1 -> 4.5.2
Date: Tue, 16 Jun 2026 10:06:02 +0000
Message-ID: <532186.c4717350118@nixpkgs.nixlore.dev>
In-Reply-To: <532186@nixpkgs.nixlore.dev>
References: <532186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532186#issuecomment-4717350118
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532186 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `44bd912379d63e12515eff9391cf9d3420afbb9e`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- cudaPackages.cutlass
- python313Packages.apex
- python313Packages.deep-gemm
- python314Packages.apex
- python314Packages.deep-gemm
