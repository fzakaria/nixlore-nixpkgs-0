From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_compat: add redist to support CUDA>=13.4
Date: Tue, 03 Nov 2026 00:20:14 +0000
Message-ID: <582479.c6591957452@nixpkgs.nixlore.dev>
In-Reply-To: <582479@nixpkgs.nixlore.dev>
References: <582479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582479#issuecomment-6591957452
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582479 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; enableCudaDriverCompat = true; }' --package cudaPackages.cuda_compat`
Commit: `1bb3e1c1597e873915a51404a0a7ca4b9e3bb974`

---
### `x86_64-linux`

  ✅ 1 package built:

- cudaPackages.cuda_compat
