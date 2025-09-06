From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages.llvm: bug for bug compatible overrideScope usage
Date: Sat, 06 Sep 2025 16:01:07 +0000
Message-ID: <440697.c3262488138@nixpkgs.nixlore.dev>
In-Reply-To: <440697@nixpkgs.nixlore.dev>
References: <440697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440697#issuecomment-3262488138
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440697`
Commit: `d0fb9616812af6832014a7e6794a6e3923b25232`

---
### `x86_64-linux`

  :white_check_mark: 55 packages built:

- clang_12 (llvmPackages_12.clang, llvmPackages_12.libstdcxxClang)
- clang_13 (llvmPackages_13.clang, llvmPackages_13.libstdcxxClang)
- cone
- llvmPackages.clangNoCompilerRtWithLibc (llvmPackages_19.clangNoCompilerRtWithLibc)
- llvmPackages_12.clang-tools
- llvmPackages_12.clangNoLibcNoRt (llvmPackages_12.clangNoCompilerRt)
- llvmPackages_12.clangNoCompilerRtWithLibc
- llvmPackages_12.clangNoLibc (llvmPackages_12.clangNoLibcWithBasicRt)
- llvmPackages_12.clangNoLibcxx (llvmPackages_12.clangWithLibcAndBasicRt)
- llvmPackages_12.clangUseLLVM
- llvmPackages_12.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_12.compiler-rt (llvmPackages_12.compiler-rt-libc)
- llvmPackages_12.compiler-rt.dev (llvmPackages_12.compiler-rt-libc.dev)
- llvmPackages_12.compiler-rt-no-libc
- llvmPackages_12.compiler-rt-no-libc.dev
- llvmPackages_12.libcxx
- llvmPackages_12.libcxx.dev
- llvmPackages_12.libcxxClang
- llvmPackages_12.libcxxStdenv
- llvmPackages_12.libunwind
- llvmPackages_12.libunwind.dev
- llvmPackages_12.openmp
- llvmPackages_12.stdenv
- llvmPackages_13.clang-tools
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
- llvmPackages_13.libunwind
- llvmPackages_13.libunwind.dev
- llvmPackages_13.openmp
- llvmPackages_13.stdenv
- llvmPackages_14.clangNoCompilerRtWithLibc
- llvmPackages_15.clangNoCompilerRtWithLibc
- llvmPackages_16.clangNoCompilerRtWithLibc
- llvmPackages_17.clangNoCompilerRtWithLibc
- llvmPackages_18.clangNoCompilerRtWithLibc
- llvmPackages_20.clangNoCompilerRtWithLibc
- llvmPackages_21.clangNoCompilerRtWithLibc
- tests.cc-wrapper.llvmTests.llvmPackages_12.clang
- tests.cc-wrapper.llvmTests.llvmPackages_12.libcxx
- tests.cc-wrapper.llvmTests.llvmPackages_13.clang
- tests.cc-wrapper.llvmTests.llvmPackages_13.libcxx
- tests.cc-wrapper.supported
- wavm
