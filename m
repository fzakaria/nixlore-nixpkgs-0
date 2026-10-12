From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Mon, 12 Oct 2026 21:51:13 +0000
Message-ID: <572764.c6133268295@nixpkgs.nixlore.dev>
In-Reply-To: <572764@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764#issuecomment-6133268295
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --skip-package-regex python313.*`
Commit: `a1f37187acd9de60cd495a738731dadeefdcec43`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- rocmPackages.composable_kernel_base

  ✅ 81 packages built:

- adaptivecppWithRocm
- adaptivecppWithCuda
- btop-rocm
- adaptivecpp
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
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.mscclpp
- rocmPackages.mivisionx-cpu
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
- rocmPackages.rocm-smi
- rocmPackages.rocm-tests
- rocmPackages.rocminfo
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
- rocmPackages.rocprof-compute-viewer
- rocmPackages.rocprof-trace-decoder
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
- rocmPackages.tensile
- stable-diffusion-cpp-rocm
- voxtype-hip
- zluda
- rocmPackages.rccl
