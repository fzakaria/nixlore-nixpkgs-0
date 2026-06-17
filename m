From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] wasmtime: 44.0.1 -> 45.0.0
Date: Wed, 17 Jun 2026 22:38:20 +0000
Message-ID: <532290.c4736137844@nixpkgs.nixlore.dev>
In-Reply-To: <532290@nixpkgs.nixlore.dev>
References: <532290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532290#issuecomment-4736137844
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532290`
Commit: `61579709f99b96cae1973f028c803a04e00f3737`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-wasi
- python313Packages.wasmtime
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.wasmtime

  :white_check_mark: 5 packages built:

- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr
- wasmtime
