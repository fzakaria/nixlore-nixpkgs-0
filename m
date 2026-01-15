From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.tensorrt: use 10.13.0 for linux-sbsa on CUDA 12
Date: Thu, 15 Jan 2026 08:52:01 +0000
Message-ID: <480232.c3753610412@nixpkgs.nixlore.dev>
In-Reply-To: <480232@nixpkgs.nixlore.dev>
References: <480232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480232#issuecomment-3753610412
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480232 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages.tensorrt`
Commit: `2990ff2f550d92968d8df839b442004b2447b807`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cudaPackages.tensorrt
- cudaPackages.tensorrt.bin (cudaPackages.tensorrt.bin.bin, cudaPackages.tensorrt.bin.dev, cudaPackages.tensorrt.bin.include, cudaPackages.tensorrt.bin.lib, cudaPackages.tensorrt.bin.static)
- cudaPackages.tensorrt.dev (cudaPackages.tensorrt.dev.bin, cudaPackages.tensorrt.dev.dev, cudaPackages.tensorrt.dev.include, cudaPackages.tensorrt.dev.lib, cudaPackages.tensorrt.dev.static)
- cudaPackages.tensorrt.include (cudaPackages.tensorrt.include.bin, cudaPackages.tensorrt.include.dev, cudaPackages.tensorrt.include.include, cudaPackages.tensorrt.include.lib, cudaPackages.tensorrt.include.static)
- cudaPackages.tensorrt.lib (cudaPackages.tensorrt.lib.bin, cudaPackages.tensorrt.lib.dev, cudaPackages.tensorrt.lib.include, cudaPackages.tensorrt.lib.lib, cudaPackages.tensorrt.lib.static)
- cudaPackages.tensorrt.static (cudaPackages.tensorrt.static.bin, cudaPackages.tensorrt.static.dev, cudaPackages.tensorrt.static.include, cudaPackages.tensorrt.static.lib, cudaPackages.tensorrt.static.static)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- cudaPackages.tensorrt
- cudaPackages.tensorrt.bin (cudaPackages.tensorrt.bin.bin, cudaPackages.tensorrt.bin.dev, cudaPackages.tensorrt.bin.include, cudaPackages.tensorrt.bin.lib, cudaPackages.tensorrt.bin.samples, cudaPackages.tensorrt.bin.static)
- cudaPackages.tensorrt.dev (cudaPackages.tensorrt.dev.bin, cudaPackages.tensorrt.dev.dev, cudaPackages.tensorrt.dev.include, cudaPackages.tensorrt.dev.lib, cudaPackages.tensorrt.dev.samples, cudaPackages.tensorrt.dev.static)
- cudaPackages.tensorrt.include (cudaPackages.tensorrt.include.bin, cudaPackages.tensorrt.include.dev, cudaPackages.tensorrt.include.include, cudaPackages.tensorrt.include.lib, cudaPackages.tensorrt.include.samples, cudaPackages.tensorrt.include.static)
- cudaPackages.tensorrt.lib (cudaPackages.tensorrt.lib.bin, cudaPackages.tensorrt.lib.dev, cudaPackages.tensorrt.lib.include, cudaPackages.tensorrt.lib.lib, cudaPackages.tensorrt.lib.samples, cudaPackages.tensorrt.lib.static)
- cudaPackages.tensorrt.samples (cudaPackages.tensorrt.samples.bin, cudaPackages.tensorrt.samples.dev, cudaPackages.tensorrt.samples.include, cudaPackages.tensorrt.samples.lib, cudaPackages.tensorrt.samples.samples, cudaPackages.tensorrt.samples.static)
- cudaPackages.tensorrt.static (cudaPackages.tensorrt.static.bin, cudaPackages.tensorrt.static.dev, cudaPackages.tensorrt.static.include, cudaPackages.tensorrt.static.lib, cudaPackages.tensorrt.static.samples, cudaPackages.tensorrt.static.static)
