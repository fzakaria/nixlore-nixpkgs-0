From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix system libs
Date: Sun, 25 Oct 2026 09:06:49 +0000
Message-ID: <578522.c6395747877@nixpkgs.nixlore.dev>
In-Reply-To: <578522@nixpkgs.nixlore.dev>
References: <578522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578522#issuecomment-6395747877
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578522`
Commit: `dda8ea1b2cb19e2597e6dba2b47bf26a99560e66`

---
### `x86_64-linux`

  ❌ 12 packages failed to build:

- python313Packages.wasmtime
- python313Packages.itkwasm
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-downsample
- python314Packages.ngff-zarr
- python313Packages.ngff-zarr
- python314Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image

  ✅ 12 packages built:

- wasmtime_36
- wasmtime_48
- wasmtime
- python314Packages.wasmtime
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.itkwasm-image-io
- umple-lsp
