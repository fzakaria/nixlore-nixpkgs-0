From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocblas: move tests and benchmarks to passthru.tests
Date: Tue, 21 Oct 2025 06:11:17 +0000
Message-ID: <454088.c3424859136@nixpkgs.nixlore.dev>
In-Reply-To: <454088@nixpkgs.nixlore.dev>
References: <454088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454088#issuecomment-3424859136
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454088 --skip-package-regex python312Packages.*`
Commit: `e96455db689c4a7b7ea418ecb6dd3a72db2f72a7`

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- llama-cpp-rocm
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.hipblas
- rocmPackages.hipsolver
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocsolver
- zluda
