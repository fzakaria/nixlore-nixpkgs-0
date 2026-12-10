From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.vllm: fix CUDA build
Date: Thu, 10 Dec 2026 09:08:40 +0000
Message-ID: <599214.c7580939207@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214#issuecomment-7580939207
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599214 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `19600d0d3e008593a35cb6a0905d48f6390b858c`

---
### `x86_64-linux`

  ✅ 35 packages built:

- python314Packages.nvidia-cutlass-dsl
- python313Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cudnn-frontend
- python313Packages.nvidia-cudnn-frontend
- python314Packages.nccl4py
- python313Packages.flash-attn-4
- python313Packages.quack-kernels
- python314Packages.flashinfer-python
- python314Packages.tokenspeed-mla
- python313Packages.tokenspeed-mla
- python314Packages.transformer-engine-pytorch
- python314Packages.tokenspeed-mla-bin
- python313Packages.transformer-engine
- python314Packages.transformer-engine
- python313Packages.transformer-engine-pytorch
- python313Packages.transformer-engine-jax
- python313Packages.tokenspeed-mla-bin
- python314Packages.transformer-engine-jax
- python313Packages.nvidia-cutlass-operators
- python314Packages.flashinfer-jit-cache
- python313Packages.nccl4py
- python314Packages.nvidia-cutlass-operators
- python314Packages.quack-kernels
- python314Packages.flash-attn-4
- python313Packages.flashinfer-python
- python313Packages.torchtitan
- vllm
- python314Packages.vllm
- python314Packages.torchrl
- python313Packages.flashinfer-jit-cache
- python313Packages.vllm
- python313Packages.torchrl
- python314Packages.kserve
- python313Packages.kserve
- python314Packages.torchtitan
