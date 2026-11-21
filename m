From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_10 init
Date: Sat, 21 Nov 2026 17:11:04 +0000
Message-ID: <578136.c7066275282@nixpkgs.nixlore.dev>
In-Reply-To: <578136@nixpkgs.nixlore.dev>
References: <578136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578136#issuecomment-7066275282
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package-regex python313*`
Commit: `a231a2ba02be827caa0a3f1659450a0f36e3afa9`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- rocmPackages_7.composable_kernel_base

  ✅ 71 packages built:

- rocmPackages_7.amdsmi
- rocmPackages_7.ck4inductor
- rocmPackages_7.clang (rocmPackages_7.llvm.clang, rocmPackages_7.llvm.rocm-toolchain, rocmPackages_7.rocm-toolchain)
- rocmPackages_7.clr
- rocmPackages_7.aqlprofile
- rocmPackages_7.half
- rocmPackages_7.hip-common
- rocmPackages_7.composable_kernel
- rocmPackages_7.hipblas-common
- rocmPackages_7.hipblaslt
- rocmPackages_7.hipcc
- rocmPackages_7.hipcub
- rocmPackages_7.hipfft
- rocmPackages_7.hipfort
- rocmPackages_7.hipify
- rocmPackages_7.hiprand
- rocmPackages_7.hiprt
- rocmPackages_7.hipblas
- rocmPackages_7.hipsparse
- rocmPackages_7.hipsolver
- rocmPackages_7.hsakmt (rocmPackages_7.rocm-runtime)
- rocmPackages_7.llvm.bintools
- rocmPackages_7.llvm.clang-unwrapped
- rocmPackages_7.llvm.compiler-rt (rocmPackages_7.llvm.compiler-rt-libc)
- rocmPackages_7.llvm.libcxx
- rocmPackages_7.llvm.lld
- rocmPackages_7.llvm.llvm
- rocmPackages_7.openmp (rocmPackages_7.llvm.openmp)
- rocmPackages_7.stdenv (rocmPackages_7.rocmClangStdenv)
- rocmPackages_7.hipsparselt
- rocmPackages_7.miopen (rocmPackages_7.miopen-hip)
- rocmPackages_7.aotriton
- rocmPackages_7.migraphx
- rocmPackages_7.mivisionx-cpu
- rocmPackages_7.mpi (rocmPackages_7.openmpi)
- rocmPackages_7.mscclpp
- rocmPackages_7.mivisionx (rocmPackages_7.mivisionx-hip)
- rocmPackages_7.rccl
- rocmPackages_7.rdc
- rocmPackages_7.rocblas
- rocmPackages_7.rocfft
- rocmPackages_7.rocgdb
- rocmPackages_7.rocm-bandwidth-test
- rocmPackages_7.rocm-cmake
- rocmPackages_7.rocm-comgr
- rocmPackages_7.rocm-core
- rocmPackages_7.rocm-device-libs
- rocmPackages_7.rocdbgapi
- rocmPackages_7.rocm-smi
- rocmPackages_7.rocm-tests
- rocmPackages_7.rocminfo
- rocmPackages_7.rocmlir (rocmPackages_7.rocmlir-rock)
- rocmPackages_7.rocprim
- rocmPackages_7.rocprof-compute-viewer
- rocmPackages_7.rocprof-trace-decoder
- rocmPackages_7.rocprofiler
- rocmPackages_7.rocprofiler-register
- rocmPackages_7.rocprofiler-sdk
- rocmPackages_7.rocr-debug-agent
- rocmPackages_7.rocrand
- rocmPackages_7.rocshmem
- rocmPackages_7.rocm-docs-core
- rocmPackages_7.rocsolver
- rocmPackages_7.rocthrust
- rocmPackages_7.rocsparse
- rocmPackages_7.roctracer
- rocmPackages_7.rocwmma
- rocmPackages_7.rpp (rocmPackages_7.rpp-hip)
- rocmPackages_7.rpp-cpu
- rocmPackages_7.tensile
- rocmPackages_7.rocalution
