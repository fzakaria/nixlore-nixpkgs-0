From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: Add `cuda_nvcc` to buildDeps if building with cuda.
Date: Thu, 06 Nov 2025 17:56:21 +0000
Message-ID: <459164.c3498640363@nixpkgs.nixlore.dev>
In-Reply-To: <459164@nixpkgs.nixlore.dev>
References: <459164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459164#issuecomment-3498640363
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459164 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package ucc`
Commit: `f8e94b87828a5874fa1f0be9f33df6cf3c3a9df7`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ucc
- ucc.dev (ucc.dev.dev)
