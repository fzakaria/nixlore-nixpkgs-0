From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.26.2 -> 2.27.6
Date: Sat, 26 Jul 2025 11:30:03 +0000
Message-ID: <427804.c3121655004@nixpkgs.nixlore.dev>
In-Reply-To: <427804@nixpkgs.nixlore.dev>
References: <427804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427804#issuecomment-3121655004
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427804 --extra-nixpkgs-config '{ allowAliases = false; allowBroken = false; allowUnfree = true; checkMeta = true; contentAddressedByDefault = false; cudaCapabilities = [ "8.9" ]; cudaSupport = true; }'`
Commit: `fca9a6cbbe49b5ebd4c3fe596d4ed0d77def63d8`

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- cudaPackages.nccl
- cudaPackages.nccl.dev
- cudaPackages_11.nccl
- cudaPackages_11.nccl.dev
- opensplatWithCuda
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.jax-cuda12-pjrt
- python312Packages.jax-cuda12-plugin
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- python312Packages.torchaudio-bin
- python312Packages.torchaudio-bin.dist
- python312Packages.torchvision-bin
- python312Packages.torchvision-bin.dist
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib
- python313Packages.torchaudio-bin
- python313Packages.torchaudio-bin.dist
- python313Packages.torchvision-bin
- python313Packages.torchvision-bin.dist
