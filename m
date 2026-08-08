From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cutlass: 4.6.1 -> 4.6.2
Date: Sat, 08 Aug 2026 22:16:36 +0000
Message-ID: <550605.c5228454023@nixpkgs.nixlore.dev>
In-Reply-To: <550605@nixpkgs.nixlore.dev>
References: <550605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550605#issuecomment-5228454023
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550605 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `dc64a4d270c7940263843ffacab85ded5983f443`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- cudaPackages.cutlass
- mistral-rs
- python313Packages.apex
- python313Packages.deep-gemm
- python314Packages.apex
- python314Packages.deep-gemm
- tests.config-nix-unit
