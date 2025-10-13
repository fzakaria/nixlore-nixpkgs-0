From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.hipblaslt: massively reduce peak disk space usage
Date: Mon, 13 Oct 2025 00:05:25 +0000
Message-ID: <451188.c3395490540@nixpkgs.nixlore.dev>
In-Reply-To: <451188@nixpkgs.nixlore.dev>
References: <451188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451188#issuecomment-3395490540
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451188`
Commit: `4374426f0ee8eed7d41c68423d511d68d97bfb86`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rocmPackages.mivisionx (rocmPackages.mivisionx-hip) (will be fixed by #448970)

  :white_check_mark: 24 packages built:

- llama-cpp-rocm
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.hipblas
- rocmPackages.hipblaslt
- rocmPackages.hipblaslt.benchmark
- rocmPackages.hipsolver
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocsolver
- zluda
