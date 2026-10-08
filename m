From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opensubdiv: cleanup, fix build on CUDA 13
Date: Thu, 08 Oct 2026 19:35:36 +0000
Message-ID: <571724.c6067584044@nixpkgs.nixlore.dev>
In-Reply-To: <571724@nixpkgs.nixlore.dev>
References: <571724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571724#issuecomment-6067584044
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571724 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package cudaPackages_13.pkgs.blender`
Commit: `f3f281df22ff3d5151cfdf9d20b4e3176e2d46a1`

---
### `x86_64-linux`

  ✅ 13 packages built:

- opensubdiv
- python314Packages.openusd
- python313Packages.openusd
- blender
- blender-oneapi
- openusd
- blendfarm
- f3d
- exhibit
- vtk_9_6
- python314Packages.f3d
- cudaPackages_13.pkgs.blender
- python313Packages.f3d
