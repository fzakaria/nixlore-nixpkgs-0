From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Sat, 22 Nov 2025 14:41:49 +0000
Message-ID: <463032.c3566767038@nixpkgs.nixlore.dev>
In-Reply-To: <463032@nixpkgs.nixlore.dev>
References: <463032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463032#issuecomment-3566767038
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463032 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.vllm --package python312Packages.vllm`
Commit: `d1df86e725fa4de3b2e79f861b8b8552718e8dd1`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.vllm
- python312Packages.vllm.dist (python312Packages.vllm.dist.dist)
- python313Packages.vllm
- python313Packages.vllm.dist (python313Packages.vllm.dist.dist)

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.vllm
- python312Packages.vllm.dist
- python313Packages.vllm
- python313Packages.vllm.dist
