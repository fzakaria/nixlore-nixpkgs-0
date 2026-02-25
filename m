From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.clr: add $out/lib to libamdhip64.so's rpath
Date: Wed, 25 Feb 2026 16:25:08 +0000
Message-ID: <493411.c3960454768@nixpkgs.nixlore.dev>
In-Reply-To: <493411@nixpkgs.nixlore.dev>
References: <493411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493411#issuecomment-3960454768
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493411 --skip-package-regex python313Packages.*`
Commit: `c51c95fad07b9ae8e59a98879af13e85bdb594b2`

---
### `x86_64-linux`

  :white_check_mark: 63 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- llama-cpp-rocm
- llama-cpp-rocm.dev
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- opensplatWithRocm
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- rocmPackages.aotriton
- rocmPackages.aotriton.debug
- rocmPackages.aqlprofile
- rocmPackages.clr
- rocmPackages.clr.debug
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.hipblas
- rocmPackages.hipblaslt
- rocmPackages.hipblaslt.benchmark
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hiprand
- rocmPackages.hiprt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.mpi.dev (rocmPackages.openmpi.dev)
- rocmPackages.mpi.man (rocmPackages.openmpi.man)
- rocmPackages.mscclpp
- rocmPackages.rccl
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocblas.benchmark
- rocmPackages.rocblas.test
- rocmPackages.rocfft
- rocmPackages.rocm-tests
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-register
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.tensile
- rocmPackages.tensile.dist
- stable-diffusion-cpp-rocm
- stable-diffusion-cpp-rocm.dev
- zluda
