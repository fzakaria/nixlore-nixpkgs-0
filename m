From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unpin old GCCs
Date: Sat, 16 Aug 2025 22:51:07 +0000
Message-ID: <434139.c3193950080@nixpkgs.nixlore.dev>
In-Reply-To: <434139@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139#issuecomment-3193950080
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434139`
Commit: `0620a3f56672037013da3ed7d2803cce5fc8caf8`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- chow-tape-model

  :x: 6 packages failed to build:

- driversi686Linux.amdvlk
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda

  :white_check_mark: 96 packages built:

- anytype
- anytype-heart
- bant
- bazel (bazel_6)
- bfc
- clang_13 (llvmPackages_13.clang, llvmPackages_13.libstdcxxClang)
- cling
- cone
- dale
- dmd
- envoy
- falcon
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- klee
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- lld_13 (llvmPackages_13.lld)
- lld_13.dev (llvmPackages_13.lld.dev)
- lld_13.lib (llvmPackages_13.lld.lib)
- llvmPackages_13.bintools
- llvmPackages_13.bintools-unwrapped
- llvmPackages_13.bintoolsNoLibc
- llvmPackages_13.clang-manpages
- llvmPackages_13.clang-manpages.debug
- llvmPackages_13.clang-tools
- llvmPackages_13.libclang (llvmPackages_13.clang-unwrapped)
- llvmPackages_13.libclang.debug (llvmPackages_13.clang-unwrapped.debug)
- llvmPackages_13.libclang.dev (llvmPackages_13.clang-unwrapped.dev)
- llvmPackages_13.libclang.lib (llvmPackages_13.clang-unwrapped.lib)
- llvmPackages_13.libclang.python (llvmPackages_13.clang-unwrapped.python)
- llvmPackages_13.clangNoLibcNoRt (llvmPackages_13.clangNoCompilerRt)
- llvmPackages_13.clangNoCompilerRtWithLibc
- llvmPackages_13.clangNoLibc (llvmPackages_13.clangNoLibcWithBasicRt)
- llvmPackages_13.clangNoLibcxx (llvmPackages_13.clangWithLibcAndBasicRt)
- llvmPackages_13.clangUseLLVM
- llvmPackages_13.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_13.compiler-rt (llvmPackages_13.compiler-rt-libc)
- llvmPackages_13.compiler-rt.dev (llvmPackages_13.compiler-rt-libc.dev)
- llvmPackages_13.compiler-rt-no-libc
- llvmPackages_13.compiler-rt-no-libc.dev
- llvmPackages_13.libcxx
- llvmPackages_13.libcxx.dev
- llvmPackages_13.libcxxClang
- llvmPackages_13.libcxxStdenv
- llvm_13 (llvmPackages_13.llvm)
- llvm_13.dev (llvmPackages_13.llvm.dev)
- llvm_13.lib (llvmPackages_13.llvm.lib)
- llvm_13.python (llvmPackages_13.llvm.python)
- llvmPackages_13.libunwind
- llvmPackages_13.libunwind.dev
- llvmPackages_13.llvm-manpages
- llvmPackages_13.openmp
- llvmPackages_13.stdenv
- llvmPackages_13.tblgen
- oclgrind
- perf_data_converter
- pomerium
- protoc-gen-js
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.itk
- python312Packages.jaxlib-build
- python312Packages.jaxlib-build.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python313Packages.itk
- python313Packages.jaxlib-build
- python313Packages.jaxlib-build.dist
- tests.cc-wrapper.llvmTests.llvmPackages_13.clang
- tests.cc-wrapper.llvmTests.llvmPackages_13.libcxx
- tests.cc-wrapper.supported
- verible
- veridian
- xeus-cling

---
### `aarch64-linux`

  :x: 1 package failed to build:

- libsForQt5.kdev-python (plasma5Packages.kdev-python)

  :white_check_mark: 91 packages built:

- anytype
- anytype-heart
- bant
- bazel (bazel_6)
- clang_13 (llvmPackages_13.clang, llvmPackages_13.libstdcxxClang)
- cling
- cone
- dale
- envoy
- falcon
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- lld_13 (llvmPackages_13.lld)
- lld_13.dev (llvmPackages_13.lld.dev)
- lld_13.lib (llvmPackages_13.lld.lib)
- llvmPackages_13.bintools
- llvmPackages_13.bintools-unwrapped
- llvmPackages_13.bintoolsNoLibc
- llvmPackages_13.clang-manpages
- llvmPackages_13.clang-manpages.debug
- llvmPackages_13.clang-tools
- llvmPackages_13.libclang (llvmPackages_13.clang-unwrapped)
- llvmPackages_13.libclang.debug (llvmPackages_13.clang-unwrapped.debug)
- llvmPackages_13.libclang.dev (llvmPackages_13.clang-unwrapped.dev)
- llvmPackages_13.libclang.lib (llvmPackages_13.clang-unwrapped.lib)
- llvmPackages_13.libclang.python (llvmPackages_13.clang-unwrapped.python)
- llvmPackages_13.clangNoLibcNoRt (llvmPackages_13.clangNoCompilerRt)
- llvmPackages_13.clangNoCompilerRtWithLibc
- llvmPackages_13.clangNoLibc (llvmPackages_13.clangNoLibcWithBasicRt)
- llvmPackages_13.clangNoLibcxx (llvmPackages_13.clangWithLibcAndBasicRt)
- llvmPackages_13.clangUseLLVM
- llvmPackages_13.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_13.compiler-rt (llvmPackages_13.compiler-rt-libc)
- llvmPackages_13.compiler-rt.dev (llvmPackages_13.compiler-rt-libc.dev)
- llvmPackages_13.compiler-rt-no-libc
- llvmPackages_13.compiler-rt-no-libc.dev
- llvmPackages_13.libcxx
- llvmPackages_13.libcxx.dev
- llvmPackages_13.libcxxClang
- llvmPackages_13.libcxxStdenv
- llvm_13 (llvmPackages_13.llvm)
- llvm_13.dev (llvmPackages_13.llvm.dev)
- llvm_13.lib (llvmPackages_13.llvm.lib)
- llvm_13.python (llvmPackages_13.llvm.python)
- llvmPackages_13.libunwind
- llvmPackages_13.libunwind.dev
- llvmPackages_13.llvm-manpages
- llvmPackages_13.openmp
- llvmPackages_13.stdenv
- llvmPackages_13.tblgen
- oclgrind
- perf_data_converter
- pomerium
- protoc-gen-js
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.jaxlib-build
- python312Packages.jaxlib-build.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python313Packages.jaxlib-build
- python313Packages.jaxlib-build.dist
- tests.cc-wrapper.llvmTests.llvmPackages_13.clang
- tests.cc-wrapper.llvmTests.llvmPackages_13.libcxx
- tests.cc-wrapper.supported
- verible
- veridian
- xeus-cling

---

Error logs: `x86_64-linux`

driversi686Linux.amdvlk
<pre>Compiling (dxc spirv=True) EncodeHwBvh3_1.hlsl:EncodeHwBvh3_1 -> EncodeHwBvh3_1_spv.h...Failure
Compiling (dxc spirv=True) BuildSingleThreadGroup.hlsl:BuildSingleThreadGroup -> BuildSingleThreadGroup64_spv.h...Failure
Compiling (dxc spirv=True) BuildSingleThreadGroup.hlsl:BuildSingleThreadGroup -> BuildSingleThreadGroup32_spv.h...Failure
Compiling (dxc spirv=True) BuildTrivialBvh.hlsl:BuildTrivialBvh -> BuildTrivialBvh_spv.h...Failure
Compiling (dxc spirv=True) BuildPLOC.hlsl:BuildPLOC -> BuildPLOC_spv.h...Success
Compiling (dxc spirv=True) BuildParallel.hlsl:BuildBvh -> BuildParallelRtip3x_spv.h...Failure
Compiling (dxc spirv=True) Update3_1.hlsl:Update3_1 -> Update3_1_spv.h...Success
Compiling (dxc spirv=True) Update.hlsl:UpdateTriangles -> UpdateTriangles_spv.h...Success
Compiling (dxc spirv=True) Rebraid.hlsl:Rebraid -> Rebraid_spv.h...Success
[2000/3013] Building AMDGPUGenSearchableTables.inc...
[2001/3013] Building AMDGPUGenSubtargetInfo.inc...
[2002/3013] Building CXX object compiler/llvm/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/InstrEmitter.cpp.o
[2003/3013] Building CXX object compiler/llvm/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/FunctionLoweringInfo.cpp.o
[2004/3013] Building CXX object compiler/llvm/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/FastISel.cpp.o
[2005/3013] Building CXX object compiler/llvm/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/LegalizeDAG.cpp.o
[2006/3013] Building AMDGPUGenRegisterBank.inc...
[2007/3013] Building AMDGPUGenRegisterInfo.inc...
[2008/3013] Building CXX object compiler/llvm/lib/Passes/CMakeFiles/LLVMPasses.dir/PassBuilder.cpp.o
[2009/3013] Building CXX object compiler/llvm/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/DAGCombiner.cpp.o
ninja: build stopped: subcommand failed.</pre>

libsForQt5.kdev-python
<pre>/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/pyconfig.h:24:9: warning: "ALIGNOF_MAX_ALIGN_T" redefined
   24 | #define ALIGNOF_MAX_ALIGN_T 16
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/pyport.h:602:12: note: this is the location of the previous definition
  602 | #   define ALIGNOF_MAX_ALIGN_T _Alignof(long double)
      |            ^~~~~~~~~~~~~~~~~~~
/build/kdev-python-23.08.5/parser/astbuilder.cpp: In member function 'Python::CodeAst::Ptr Python::AstBuilder::parse(const QUrl&, QString&)':
/build/kdev-python-23.08.5/parser/astbuilder.cpp:96:5: warning: 'Py_NoSiteFlag' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   96 |     Py_NoSiteFlag = 1;
      |     ^~~~~~~~~~~~~
In file included from /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/Python.h:76,
                 from /build/kdev-python-23.08.5/parser/python_header.h:21:
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/cpython/pydebug.h:14:37: note: declared here
   14 | Py_DEPRECATED(3.12) PyAPI_DATA(int) Py_NoSiteFlag;
      |                                     ^~~~~~~~~~~~~
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:169: parser/CMakeFiles/kdevpythonparser.dir/astbuilder.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:183: parser/CMakeFiles/kdevpythonparser.dir/asttransformer.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:732: parser/CMakeFiles/kdevpythonparser.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

Error logs: `aarch64-linux`

libsForQt5.kdev-python
<pre>/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/pyconfig.h:24:9: warning: "ALIGNOF_MAX_ALIGN_T" redefined
   24 | #define ALIGNOF_MAX_ALIGN_T 16
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/pyport.h:602:12: note: this is the location of the previous definition
  602 | #   define ALIGNOF_MAX_ALIGN_T _Alignof(long double)
      |            ^~~~~~~~~~~~~~~~~~~
/build/kdev-python-23.08.5/parser/astbuilder.cpp: In member function 'Python::CodeAst::Ptr Python::AstBuilder::parse(const QUrl&, QString&)':
/build/kdev-python-23.08.5/parser/astbuilder.cpp:96:5: warning: 'Py_NoSiteFlag' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   96 |     Py_NoSiteFlag = 1;
      |     ^~~~~~~~~~~~~
In file included from /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/Python.h:76,
                 from /build/kdev-python-23.08.5/parser/python_header.h:21:
/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/cpython/pydebug.h:14:37: note: declared here
   14 | Py_DEPRECATED(3.12) PyAPI_DATA(int) Py_NoSiteFlag;
      |                                     ^~~~~~~~~~~~~
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:183: parser/CMakeFiles/kdevpythonparser.dir/asttransformer.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:169: parser/CMakeFiles/kdevpythonparser.dir/astbuilder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:732: parser/CMakeFiles/kdevpythonparser.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

After the last push only the driver remains odd. Everything else LGTM.
