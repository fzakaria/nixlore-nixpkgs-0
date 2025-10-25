From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: fix Blackwell support
Date: Sat, 25 Oct 2025 18:15:47 +0000
Message-ID: <455364.c3446994905@nixpkgs.nixlore.dev>
In-Reply-To: <455364@nixpkgs.nixlore.dev>
References: <455364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455364#issuecomment-3446994905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455364 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `59d8696fe6a33d833c7873f11e9cf7e2f45f3d29`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- nixpkgs-manual
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist
