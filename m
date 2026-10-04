From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 48.0.1 -> 49.0.2
Date: Sun, 04 Oct 2026 05:56:02 +0000
Message-ID: <567149.c5977105360@nixpkgs.nixlore.dev>
In-Reply-To: <567149@nixpkgs.nixlore.dev>
References: <567149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567149#issuecomment-5977105360
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build errors in https://github.com/NixOS/nixpkgs/pull/567149#issuecomment-5931516080 would get fixed by #534810:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- python313Packages.pydicom-seg
- python314Packages.pydicom-seg

  ✅ 53 packages built:

- itk (itk_5)
- ezminc
- elastix
- itk_5_2
- c3d
- python313Packages.gdcm
- mrtrix
- octavePackages.dicom
- otb
- ants
- gdcm
- python313Packages.itk
- python313Packages.dicom2nifti
- python313Packages.itkwasm
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.napari-nifti
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.simpleitk
- python313Packages.pyradiomics
- python313Packages.wasmtime
- python313Packages.itkwasm-downsample-wasi
- python314Packages.gdcm
- python314Packages.itk
- python314Packages.dicom2nifti
- python313Packages.itkwasm-image-io
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.itkwasm-image-io
- python314Packages.medvol
- python314Packages.napari-nifti
- python314Packages.medpy
- python313Packages.pyotb
- python314Packages.pyradiomics
- python314Packages.simpleitk
- python314Packages.ngff-zarr
- python314Packages.wasmtime
- simpleitk
- vtk-dicom
- wasmtime
- python313Packages.ngff-zarr
- python314Packages.pyotb
- python314Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image
- python314Packages.torchio
- python313Packages.torchio
