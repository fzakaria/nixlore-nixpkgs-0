From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: support multiple versions of cudaPackages
Date: Tue, 28 Apr 2026 10:59:07 +0000
Message-ID: <514183.c4334596363@nixpkgs.nixlore.dev>
In-Reply-To: <514183@nixpkgs.nixlore.dev>
References: <514183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514183#issuecomment-4334596363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514183 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.cuda-bindings.gpuCheck --package python314Packages.cuda-bindings.gpuCheck`
Commit: `1e646f0ec7eafe2e9f0ed1a7e185b5343cbcdf40`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.cuda-bindings.gpuCheck
- python314Packages.cuda-bindings.gpuCheck.dist (python314Packages.cuda-bindings.gpuCheck.dist.dist)
- python3Packages.cuda-bindings.gpuCheck
- python3Packages.cuda-bindings.gpuCheck.dist (python3Packages.cuda-bindings.gpuCheck.dist.dist)
