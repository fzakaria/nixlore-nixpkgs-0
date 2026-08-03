From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: unstable-2025-11-14 -> 7.0.0
Date: Mon, 03 Aug 2026 18:31:27 +0000
Message-ID: <546860.c5170260517@nixpkgs.nixlore.dev>
In-Reply-To: <546860@nixpkgs.nixlore.dev>
References: <546860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546860#issuecomment-5170260517
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546860 --additional-package pkgsCuda.intel-llvm --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-spir64 --additional-package intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsRocm.onedpl --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-spir64 --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu --additional-package intel-llvm --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa --additional-package pkgsRocm.intel-llvm --additional-package intel-llvm.tests.sycl-compile-spir64 --additional-package pkgsCuda.onedpl --additional-package onedpl`
Commit: `37130349f2b19b6d38d9242c82a2deea00043401`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- intel-llvm
- intel-llvm.tests.sycl-compile-native_cpu
- intel-llvm.tests.sycl-compile-spir64
- intelLlvmStdenv
- onedpl
- pkgsCuda.intel-llvm
- pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu
- pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64
- pkgsCuda.onedpl
- pkgsRocm.intel-llvm
- pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa
- pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64
- pkgsRocm.onedpl
