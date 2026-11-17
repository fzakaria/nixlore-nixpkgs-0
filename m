From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cuda-core: 1.2.2 -> 1.3.0
Date: Tue, 17 Nov 2026 22:52:47 +0000
Message-ID: <588984.c6963348506@nixpkgs.nixlore.dev>
In-Reply-To: <588984@nixpkgs.nixlore.dev>
References: <588984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588984#issuecomment-6963348506
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588984 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `8da452ee60a9c98b70efe9138b042611d84545fb`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- vllm
- python313Packages.vllm
- python314Packages.vllm
- python313Packages.kserve
- python314Packages.kserve
- python313Packages.torchrl

  ✅ 16 packages built:

- python313Packages.cuda-cccl
- python313Packages.nccl4py
- python314Packages.cuda-cccl
- python313Packages.numba-cuda
- python313Packages.nvmath-python
- python313Packages.cuda-core
- python314Packages.nvmath-python
- python313Packages.flashinfer-jit-cache
- python313Packages.flashinfer-python
- python314Packages.cuda-core
- python314Packages.numba-cuda
- python314Packages.nccl4py
- python313Packages.emerge
- python314Packages.flashinfer-python
- python314Packages.flashinfer-jit-cache
- python314Packages.emerge
