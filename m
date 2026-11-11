From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emhash: 1.1.0 -> 1.3.0
Date: Wed, 11 Nov 2026 11:35:42 +0000
Message-ID: <583342.c6794741683@nixpkgs.nixlore.dev>
In-Reply-To: <583342@nixpkgs.nixlore.dev>
References: <583342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583342#issuecomment-6794741683
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583342 --tests --skip-package blender-oneapi`
Commit: `8d46e5c4225299b41898a3dd703d39fac30ea39c`

---
### `x86_64-linux`

  ✅ 5 tests built:

- intelLlvmStdenv.tests.succeedOnFailure
- intel-llvm.tests.sycl-compile-spir64
- intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- intel-llvm.tests.sycl-compile-native_cpu
- intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures

  ✅ 6 packages built:

- emhash
- onedpl (intel-llvm.tests.onedpl)
- intelLlvmStdenv
- oneMath
- intel-llvm
- generic-sycl-components
