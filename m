From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.11.0 -> 3.1.12.0
Date: Thu, 02 Apr 2026 01:45:23 +0000
Message-ID: <505661.c4174077683@nixpkgs.nixlore.dev>
In-Reply-To: <505661@nixpkgs.nixlore.dev>
References: <505661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505661#issuecomment-4174077683
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505661`
Commit: `8d1284d20bc9a10ae352d8a333fc4e3beb460293`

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

  :x: 16 packages failed to build:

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
- python314Packages.openshadinglanguage
- python314Packages.openusd
- python314Packages.pymeshlab
- vtk_9_6

  :white_check_mark: 8 packages built:

- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
