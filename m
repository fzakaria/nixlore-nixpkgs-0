From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: fix eval after intel-compute-runtime drivers output removal
Date: Thu, 10 Sep 2026 21:58:03 +0000
Message-ID: <561994.c5625988810@nixpkgs.nixlore.dev>
In-Reply-To: <561994@nixpkgs.nixlore.dev>
References: <561994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561994#issuecomment-5625988810
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561994 --additional-package pkgsCuda.intel-llvm --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa --additional-package pkgsRocm.intel-llvm.tests.onedpl --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-spir64 --additional-package intel-llvm.tests.onedpl --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda --additional-package pkgsRocm.intel-llvm --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu --additional-package intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsCuda.intel-llvm.tests.onedpl --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-spir64 --additional-package intel-llvm --additional-package intel-llvm.tests.sycl-compile-spir64`
Commit: `f384865105f34814d06be61006fe85e7120e3653`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- intel-llvm
- intel-llvm.tests.onedpl
- intel-llvm.tests.sycl-compile-native_cpu
- intel-llvm.tests.sycl-compile-spir64
- pkgsCuda.intel-llvm
- pkgsCuda.intel-llvm.tests.onedpl
- pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu
- pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64
- pkgsRocm.intel-llvm
- pkgsRocm.intel-llvm.tests.onedpl
- pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa
- pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64
