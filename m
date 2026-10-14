From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-cutlass-operators: init at 0.3.0; python3Packages.nvidia-matmul-heuristics: init at 0.1.0.27
Date: Wed, 14 Oct 2026 18:08:28 +0000
Message-ID: <573384.c6175049435@nixpkgs.nixlore.dev>
In-Reply-To: <573384@nixpkgs.nixlore.dev>
References: <573384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573384#issuecomment-6175049435
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573384 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package python313Packages.nvidia-cutlass-operators.gpuCheck --additional-package python314Packages.nvidia-cutlass-operators.gpuCheck`
Commit: `6fe5d63300e9bd1110b6fd17c45663f55b96d52d`

---
### `x86_64-linux`

  ✅ 6 packages built:

- python314Packages.nvidia-matmul-heuristics
- python313Packages.nvidia-matmul-heuristics
- python314Packages.nvidia-cutlass-operators.gpuCheck
- python313Packages.nvidia-cutlass-operators.gpuCheck
- python314Packages.nvidia-cutlass-operators
- python313Packages.nvidia-cutlass-operators
