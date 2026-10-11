From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Sun, 11 Oct 2026 10:34:53 +0000
Message-ID: <572764.c6108126260@nixpkgs.nixlore.dev>
In-Reply-To: <572764@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764#issuecomment-6108126260
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --skip-package-regex python313.*`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- rocmPackages.composable_kernel_base

  ✅ 82 packages built:

- adaptivecpp
- btop-rocm
- adaptivecppWithCuda
- adaptivecppWithRocm
- magma (magma-hip)
- ollama-rocm
- llama-cpp-rocm
- rocmPackages.amdsmi (python314Packages.amdsmi)
- python314Packages.amd-aiter
- rocmPackages.aotriton
- rocmPackages.aqlprofile
- rocmPackages.ck4inductor
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocm-toolchain, rocmPackages.rocm-toolchain)
- rocmPackages.clr
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hip-common
- rocmPackages.hipblas
- rocmPackages.hipblas-common
- rocmPackages.hipblaslt
- rocmPackages.hipcc
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hiprt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hipsparselt
- rocmPackages.hsakmt (rocmPackages.rocm-runtime)
- rocmPackages.llvm.bintools
- rocmPackages.llvm.clang-unwrapped
- rocmPackages.llvm.lld
- rocmPackages.llvm.llvm
- rocmPackages.openmp (rocmPackages.llvm.openmp)
- rocmPackages.stdenv (rocmPackages.rocmClangStdenv)
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- python314Packages.torchWithRocm
- opensplatWithRocm
- rocmPackages.mivisionx-cpu
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.mscclpp
- rocmPackages.rccl
- rocmPackages.rdc
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocdbgapi
- rocmPackages.rocfft
- rocmPackages.rocgdb
- rocmPackages.rocm-bandwidth-test
- rocmPackages.rocm-cmake
- rocmPackages.rocm-comgr
- rocmPackages.rocm-core
- rocmPackages.rocm-device-libs
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.rocm-smi
- rocmPackages.rocm-tests
- rocmPackages.rocminfo
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
- rocmPackages.rocprof-compute-viewer
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-register
- rocmPackages.rocprofiler-sdk
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocshmem
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.rocprof-trace-decoder
- rocmPackages.tensile
- stable-diffusion-cpp-rocm
- rocmPackages.rocm-docs-core
- zluda
- voxtype-hip

Note: includes changes to rocm-docs-core that will be submitted as a separate update.
