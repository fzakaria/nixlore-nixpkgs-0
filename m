From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-cutlass-dsl: 4.8.0 -> 4.8.1
Date: Wed, 21 Oct 2026 23:07:36 +0000
Message-ID: <577006.c6328563274@nixpkgs.nixlore.dev>
In-Reply-To: <577006@nixpkgs.nixlore.dev>
References: <577006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577006#issuecomment-6328563274
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577006 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `91ffa57e5ea916d1754e9b05559c0c4e536de379`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- python313Packages.vllm-tt-plugin
- python313Packages.vllm
- python314Packages.vllm
- vllm
- python313Packages.kserve
- python314Packages.kserve
- python313Packages.torchrl

  ✅ 22 packages built:

- python314Packages.nccl4py
- python314Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.flash-attn-4
- python314Packages.tokenspeed-mla
- python314Packages.tokenspeed-mla-bin
- python314Packages.quack-kernels
- python313Packages.nccl4py
- python314Packages.transformer-engine-pytorch
- python313Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cudnn-frontend
- python313Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.tokenspeed-mla
- python313Packages.nvidia-cudnn-frontend
- python314Packages.flash-attn-4
- python314Packages.flashinfer-python
- python313Packages.quack-kernels
- python313Packages.flashinfer-python
- python313Packages.tokenspeed-mla-bin
- python313Packages.transformer-engine-pytorch
- python313Packages.transformer-engine-jax
- python313Packages.transformer-engine
