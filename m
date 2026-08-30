From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cuda-pathfinder: 1.6.0 -> 1.8.0
Date: Sun, 30 Aug 2026 21:33:46 +0000
Message-ID: <554914.c5471392393@nixpkgs.nixlore.dev>
In-Reply-To: <554914@nixpkgs.nixlore.dev>
References: <554914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554914#issuecomment-5471392393
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554914 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `365dd9ab4c56e71f282f65869be17da65b99b36c`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- python314Packages.kserve
- python314Packages.vllm
- tebreak
- vllm

  :white_check_mark: 39 packages built:

- alpaca
- backgroundremover
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.cuda-core
- python313Packages.cuda-pathfinder
- python313Packages.cupy
- python313Packages.emerge
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.nccl4py
- python313Packages.nvidia-cutlass
- python313Packages.nvmath-python
- python313Packages.pettingzoo
- python313Packages.pymatting
- python313Packages.rembg
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.vmas
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.cuda-core
- python314Packages.cuda-pathfinder
- python314Packages.cupy
- python314Packages.emerge
- python314Packages.nccl4py
- python314Packages.nvidia-cutlass
- python314Packages.nvmath-python
- python314Packages.pymatting
- python314Packages.rembg
- python314Packages.scanpy
- python314Packages.scikit-bio
- rembg
