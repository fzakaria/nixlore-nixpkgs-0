From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-resiliency-ext: fix, run tests
Date: Wed, 14 Oct 2026 17:11:46 +0000
Message-ID: <574054.c6173976798@nixpkgs.nixlore.dev>
In-Reply-To: <574054@nixpkgs.nixlore.dev>
References: <574054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574054#issuecomment-6173976798
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574054 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package python314Packages.nvidia-resiliency-ext.gpuCheck --additional-package python313Packages.nvidia-resiliency-ext.gpuCheck`
Commit: `feb680f993242f4c20538349d9494aa2b72a5bdc`

---
### `x86_64-linux`

  ✅ 4 packages built:

- python314Packages.nvidia-resiliency-ext
- python314Packages.nvidia-resiliency-ext.gpuCheck
- python313Packages.nvidia-resiliency-ext.gpuCheck
- python313Packages.nvidia-resiliency-ext
