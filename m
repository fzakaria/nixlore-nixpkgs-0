From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cutlass: 3.9.2 -> 4.5.1
Date: Wed, 03 Jun 2026 15:34:39 +0000
Message-ID: <527582.c4614093521@nixpkgs.nixlore.dev>
In-Reply-To: <527582@nixpkgs.nixlore.dev>
References: <527582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527582#issuecomment-4614093521
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527582 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `9384fdf955c649eba79e8fc55c1317258dbb065b`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- cudaPackages.cutlass
- python313Packages.apex
- python313Packages.deep-gemm
- python314Packages.apex
- python314Packages.deep-gemm
