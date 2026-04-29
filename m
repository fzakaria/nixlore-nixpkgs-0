From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.12.0 -> 3.1.13.1
Date: Wed, 29 Apr 2026 02:02:12 +0000
Message-ID: <514449.c4340335620@nixpkgs.nixlore.dev>
In-Reply-To: <514449@nixpkgs.nixlore.dev>
References: <514449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514449#issuecomment-4340335620
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514449`
Commit: `1a0448779e92095891a1611d8e99c87e4d5481fd`

---
### `x86_64-linux`

  :x: 77 packages failed to build:

- arrow
- blender
- blendfarm
- colmap
- colmapWithCuda
- embree
- exhibit
- f3d
- f3d.man
- find-billy
- godot (godotPackages.godot, godotPackages_4.godot, godotPackages_4_6.godot, godot_4, godot_4_6)
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_6.godot-mono, godot_4-mono, godot_4_6-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_6.godot-mono.debug, godot_4-mono.debug, godot_4_6-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_6.godot-mono.man, godot_4-mono.man, godot_4_6-mono.man)
- godot.debug (godotPackages.godot.debug, godotPackages_4.godot.debug, godotPackages_4_6.godot.debug, godot_4.debug, godot_4_6.debug)
- godot.man (godotPackages.godot.man, godotPackages_4.godot.man, godotPackages_4_6.godot.man, godot_4.man, godot_4_6.man)
- godotPackages.export-template (godotPackages_4.export-template, godotPackages_4_6.export-template)
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_6.export-template-mono)
- godotPackages.export-template-mono.debug (godotPackages_4.export-template-mono.debug, godotPackages_4_6.export-template-mono.debug)
- godotPackages.export-template.debug (godotPackages_4.export-template.debug, godotPackages_4_6.export-template.debug)
- godotPackages_4_3.export-template
- godotPackages_4_3.export-template-mono
- godotPackages_4_3.export-template-mono.debug
- godotPackages_4_3.export-template.debug
- godot_4_3 (godotPackages_4_3.godot)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- godot_4_3.debug (godotPackages_4_3.godot.debug)
- godot_4_3.man (godotPackages_4_3.godot.man)
- godotPackages_4_4.export-template
- godotPackages_4_4.export-template-mono
- godotPackages_4_4.export-template-mono.debug
- godotPackages_4_4.export-template.debug
- godot_4_4 (godotPackages_4_4.godot)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- godot_4_4.debug (godotPackages_4_4.godot.debug)
- godot_4_4.man (godotPackages_4_4.godot.man)
- godotPackages_4_5.export-template
- godotPackages_4_5.export-template-mono
- godotPackages_4_5.export-template-mono.debug
- godotPackages_4_5.export-template.debug
- godot_4_5 (godotPackages_4_5.godot)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_5-mono.debug (godotPackages_4_5.godot-mono.debug)
- godot_4_5-mono.man (godotPackages_4_5.godot-mono.man)
- godot_4_5.debug (godotPackages_4_5.godot.debug)
- godot_4_5.man (godotPackages_4_5.godot.man)
- godsvg
- gpupad
- materialx (python313Packages.materialx)
- meshlab
- opengamepadui
- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)
- openshadinglanguage (python313Packages.openshadinglanguage)
- openusd
- pixelorama
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.openusd
- python313Packages.pymeshlab
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.materialx
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
- python314Packages.openshadinglanguage
- python314Packages.openusd
- python314Packages.pymeshlab
- vtk_9_6

---
### `aarch64-darwin`

  :x: 21 packages failed to build:

- blender
- colmap
- embree
- f3d
- materialx (python313Packages.materialx)
- meshlab
- openshadinglanguage (python313Packages.openshadinglanguage)
- openusd
- python313Packages.f3d
- python313Packages.openusd
- python313Packages.pymeshlab
- python314Packages.f3d
- python314Packages.materialx
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
- python314Packages.openshadinglanguage
- python314Packages.openusd
- python314Packages.pymeshlab
- vtk_9_6

  :white_check_mark: 4 packages built:

- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)

---

Error logs: `aarch64-darwin`

python314Packages.openimageio
<pre>-- Installing: /nix/store/zxrn4q3jk77fd2f3smn629hgp1fdkzfd-openimageio-3.1.12.1/lib/cmake/OpenImageIO/OpenImageIOConfigVersion.cmake
-- Installing: /nix/store/zxrn4q3jk77fd2f3smn629hgp1fdkzfd-openimageio-3.1.12.1/lib/cmake/OpenImageIO/OpenImageIOTargets.cmake
-- Installing: /nix/store/zxrn4q3jk77fd2f3smn629hgp1fdkzfd-openimageio-3.1.12.1/lib/cmake/OpenImageIO/OpenImageIOTargets-release.cmake
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Moving /nix/store/zxrn4q3jk77fd2f3smn629hgp1fdkzfd-openimageio-3.1.12.1/lib/pkgconfig to /nix/store/5d66f87z494xfb4z8c9xk4ab5zkl15yx-openimageio-3.1.12.1-dev/lib/pkgconfig
Moving /nix/store/zxrn4q3jk77fd2f3smn629hgp1fdkzfd-openimageio-3.1.12.1/lib/cmake to /nix/store/5d66f87z494xfb4z8c9xk4ab5zkl15yx-openimageio-3.1.12.1-dev/lib/cmake
Patching &#x27;/nix/store/5d66f87z494xfb4z8c9xk4ab5zkl15yx-openimageio-3.1.12.1-dev/lib/pkgconfig/OpenImageIO.pc&#x27; includedir to output /nix/store/5d66f87z494xfb4z8c9xk4ab5zkl15yx-openimageio-3.1.12.1-dev
checking for references to /nix/var/nix/builds/nix-23490-238644315/ in /nix/store/1byczsrl8k08la4adwlb2v9bdwsr28ka-openimageio-3.1.12.1-bin...
patching script interpreter paths in /nix/store/1byczsrl8k08la4adwlb2v9bdwsr28ka-openimageio-3.1.12.1-bin
stripping (with command strip and flags -S) in  /nix/store/1byczsrl8k08la4adwlb2v9bdwsr28ka-openimageio-3.1.12.1-bin/bin
checking for references to /nix/var/nix/builds/nix-23490-238644315/ in /nix/store/zxrn4q3jk77fd2f3smn629hgp1fdkzfd-openimageio-3.1.12.1...
patching script interpreter paths in /nix/store/zxrn4q3jk77fd2f3smn629hgp1fdkzfd-openimageio-3.1.12.1
stripping (with command strip and flags -S) in  /nix/store/zxrn4q3jk77fd2f3smn629hgp1fdkzfd-openimageio-3.1.12.1/lib
checking for references to /nix/var/nix/builds/nix-23490-238644315/ in /nix/store/5d66f87z494xfb4z8c9xk4ab5zkl15yx-openimageio-3.1.12.1-dev...
patching script interpreter paths in /nix/store/5d66f87z494xfb4z8c9xk4ab5zkl15yx-openimageio-3.1.12.1-dev
stripping (with command strip and flags -S) in  /nix/store/5d66f87z494xfb4z8c9xk4ab5zkl15yx-openimageio-3.1.12.1-dev/lib
checking for references to /nix/var/nix/builds/nix-23490-238644315/ in /nix/store/xfrbw25w8w7xc4d9667ak3irsjbkxwsm-openimageio-3.1.12.1-doc...
patching script interpreter paths in /nix/store/xfrbw25w8w7xc4d9667ak3irsjbkxwsm-openimageio-3.1.12.1-doc
substituteStream() in derivation openimageio-3.1.12.1: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/5d66f87z494xfb4z8c9xk4ab5zkl15yx-openimageio-3.1.12.1-dev/lib/cmake/OpenImageIO/OpenImageIOTargets-release.cmake&#x27;)</pre>
