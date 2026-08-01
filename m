From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cutlass: 4.5.2 -> 4.6.1
Date: Sat, 01 Aug 2026 23:57:21 +0000
Message-ID: <541009.c5154077636@nixpkgs.nixlore.dev>
In-Reply-To: <541009@nixpkgs.nixlore.dev>
References: <541009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541009#issuecomment-5154077636
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541009 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `f1d7502238aa168bbe9ed4400271c35570a38f7f`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cudaPackages.cutlass
- mistral-rs
- python313Packages.apex
- python313Packages.deep-gemm
- python314Packages.apex
- python314Packages.deep-gemm
