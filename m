From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 49.0.2 -> 50.0.0
Date: Mon, 26 Oct 2026 16:11:44 +0000
Message-ID: <579207.c6420955499@nixpkgs.nixlore.dev>
In-Reply-To: <579207@nixpkgs.nixlore.dev>
References: <579207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579207#issuecomment-6420955499
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 579207`
Commit: [`8e569b04ae36eafa11addd37d9a521e427c5e8de`](https://github.com/NixOS/nixpkgs/commit/8e569b04ae36eafa11addd37d9a521e427c5e8de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e569b04ae36eafa11addd37d9a521e427c5e8de..pull/579207/head))
Merge: [`5513137f8c2c5b0fd452f4c895708df41c79923c`](https://github.com/NixOS/nixpkgs/commit/5513137f8c2c5b0fd452f4c895708df41c79923c)

Triggered by @nekowinston (79978224)
Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/40353782523/attempts/1

---
### `x86_64-linux`
:white_check_mark: 21 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io
- python313Packages.wasmtime
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python313Packages.ngff-zarr
- python314Packages.ngff-zarr
- python314Packages.wasmtime
- wasmtime
- python313Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image

---
### `aarch64-linux`
:white_check_mark: 17 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-downsample
- python313Packages.wasmtime
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-image-io
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.wasmtime
- wasmtime
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 8 packages failed to build:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-wasi
- python313Packages.wasmtime
:white_check_mark: 9 packages built:

- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.wasmtime
- wasmtime
