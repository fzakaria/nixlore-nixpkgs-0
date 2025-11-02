From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: remove workaround for LLVMgold-path.patch
Date: Sun, 02 Nov 2025 15:25:40 +0000
Message-ID: <457624.c3478044294@nixpkgs.nixlore.dev>
In-Reply-To: <457624@nixpkgs.nixlore.dev>
References: <457624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457624#issuecomment-3478044294
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457624`
Commit: `73b592a7556c6505337412ec0568e636527efed6`

---
### `x86_64-linux`

  :white_check_mark: 91 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- blender-hip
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
- rocmPackages.aotriton
- rocmPackages.aotriton.debug
- rocmPackages.aqlprofile
- rocmPackages.ck4inductor
- rocmPackages.ck4inductor.dist
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocm-toolchain, rocmPackages.rocm-toolchain)
- rocmPackages.clr
- rocmPackages.clr.debug
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hip-common
- rocmPackages.hipblas
- rocmPackages.hipblas-common
- rocmPackages.hipblaslt
- rocmPackages.hipblaslt.benchmark
- rocmPackages.hipcc
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hiprt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hsakmt (rocmPackages.rocm-runtime)
- rocmPackages.hsakmt.debug (rocmPackages.rocm-runtime.debug)
- rocmPackages.llvm.clang-unwrapped
- rocmPackages.llvm.clang-unwrapped.debug
- rocmPackages.llvm.clang-unwrapped.dev
- rocmPackages.llvm.clang-unwrapped.lib
- rocmPackages.llvm.clang-unwrapped.python
- rocmPackages.openmp (rocmPackages.llvm.openmp)
- rocmPackages.openmp.dev (rocmPackages.llvm.openmp.dev)
- rocmPackages.stdenv (rocmPackages.rocmClangStdenv)
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.mpi.dev (rocmPackages.openmpi.dev)
- rocmPackages.mpi.man (rocmPackages.openmpi.man)
- rocmPackages.mscclpp
- rocmPackages.rccl
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocdbgapi
- rocmPackages.rocdbgapi.doc
- rocmPackages.rocfft
- rocmPackages.rocgdb
- rocmPackages.rocm-bandwidth-test
- rocmPackages.rocm-comgr
- rocmPackages.rocm-device-libs
- rocmPackages.rocm-tests
- rocmPackages.rocminfo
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
- zluda
