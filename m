From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-python: 0.7.4 -> 0.7.7
Date: Thu, 10 Dec 2026 19:27:19 +0000
Message-ID: <593621.c7597817891@nixpkgs.nixlore.dev>
In-Reply-To: <593621@nixpkgs.nixlore.dev>
References: <593621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593621#issuecomment-7597817891
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593621 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `f3cb45aa5d189132bd81ca45876ac0500d2139e9`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- vllm
- python313Packages.vllm
- python314Packages.vllm
- python314Packages.kserve
- python313Packages.kserve
- python314Packages.torchrl
- python313Packages.torchrl

  ✅ 6 packages built:

- python314Packages.flashinfer-cubin
- python313Packages.flashinfer-cubin
- python314Packages.flashinfer-python
- python314Packages.flashinfer-jit-cache
- python313Packages.flashinfer-python
- python313Packages.flashinfer-jit-cache
