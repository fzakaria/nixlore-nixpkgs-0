From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emhash: 1.1.0 -> 1.3.0
Date: Wed, 11 Nov 2026 12:13:08 +0000
Message-ID: <583342.c6795483396@nixpkgs.nixlore.dev>
In-Reply-To: <583342@nixpkgs.nixlore.dev>
References: <583342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583342#issuecomment-6795483396
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583342 --pkgs=pkgsRocm --tests --skip-package pkgsRocm.blender-oneapi`
Commit: `8d46e5c4225299b41898a3dd703d39fac30ea39c`

---
### `x86_64-linux`

  ✅ 6 tests built:

- pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- pkgsRocm.intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsRocm.intelLlvmStdenv.tests.succeedOnFailure
- pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu

  ✅ 6 packages built:

- pkgsRocm.emhash
- pkgsRocm.intelLlvmStdenv
- pkgsRocm.onedpl (pkgsRocm.intel-llvm.tests.onedpl)
- pkgsRocm.generic-sycl-components
- pkgsRocm.intel-llvm
- pkgsRocm.oneMath
