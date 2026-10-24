From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-jit-cache: init at 0.7.2
Date: Sat, 24 Oct 2026 11:45:37 +0000
Message-ID: <574632.c6383807661@nixpkgs.nixlore.dev>
In-Reply-To: <574632@nixpkgs.nixlore.dev>
References: <574632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574632#issuecomment-6383807661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574632 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }' --additional-package python314Packages.flashinfer-jit-cache.gpuCheck --additional-package python314Packages.flashinfer-python.gpuCheck --additional-package python313Packages.flashinfer-jit-cache.gpuCheck --additional-package python313Packages.flashinfer-python.gpuCheck`
Commit: `8e89b89ad1d0d2e59d980e13031f05ea3d8452d8`

---
### `x86_64-linux`

  ✅ 5 packages built:

- python313Packages.flashinfer-jit-cache
- python313Packages.flashinfer-jit-cache.gpuCheck (python314Packages.flashinfer-jit-cache.gpuCheck)
- python314Packages.flashinfer-python.gpuCheck
- python314Packages.flashinfer-jit-cache
- python313Packages.flashinfer-python.gpuCheck
