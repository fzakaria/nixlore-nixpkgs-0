From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23.openmp: fix build for LLVM 23+
Date: Mon, 19 Oct 2026 11:11:51 +0000
Message-ID: <575569.c6265855981@nixpkgs.nixlore.dev>
In-Reply-To: <575569@nixpkgs.nixlore.dev>
References: <575569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575569#issuecomment-6265855981
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package llvmPackages_22.openmp --package llvmPackages_23.openmp --package rocmPackages.llvm.openmp`

---
### `x86_64-linux`

  ✅ 3 packages built:

- llvmPackages_22.openmp
- rocmPackages.llvm.openmp
- llvmPackages_23.openmp

Also helps with
- https://github.com/NixOS/nixpkgs/issues/566956

And may help
- https://github.com/NixOS/nixpkgs/issues/565344
- https://github.com/NixOS/nixpkgs/issues/563742
