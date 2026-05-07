From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.12.0 -> 3.1.13.1
Date: Thu, 07 May 2026 07:19:23 +0000
Message-ID: <514449.c4395007127@nixpkgs.nixlore.dev>
In-Reply-To: <514449@nixpkgs.nixlore.dev>
References: <514449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514449#issuecomment-4395007127
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514449`
Commit: `19e83074fda4d75af37b248bbe2c39a10e71e039`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- cura
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist

  :white_check_mark: 111 packages built:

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
- inkscape-extensions.inkstitch
- material-maker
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
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.embreex
- python313Packages.embreex.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.openusd
- python313Packages.pymeshlab
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.trimesh
- python313Packages.trimesh.dist
- python313Packages.yourdfpy
- python313Packages.yourdfpy.dist
- python314Packages.embreex
- python314Packages.embreex.dist
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.manifold3d
- python314Packages.manifold3d.dist
- python314Packages.materialx
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
- python314Packages.openshadinglanguage
- python314Packages.openusd
- python314Packages.pymeshlab
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.trimesh
- python314Packages.trimesh.dist
- python314Packages.yourdfpy
- python314Packages.yourdfpy.dist
- vtk_9_6

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- colmap
- f3d
- openusd
- python313Packages.f3d
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.f3d
- python314Packages.viser
- python314Packages.viser.dist
- vtk_9_6

  :white_check_mark: 40 packages built:

- blender
- embree
- inkscape-extensions.inkstitch
- materialx (python313Packages.materialx)
- meshlab
- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)
- openshadinglanguage (python313Packages.openshadinglanguage)
- python313Packages.embreex
- python313Packages.embreex.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.openusd
- python313Packages.pymeshlab
- python313Packages.trimesh
- python313Packages.trimesh.dist
- python313Packages.yourdfpy
- python313Packages.yourdfpy.dist
- python314Packages.embreex
- python314Packages.embreex.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.manifold3d
- python314Packages.manifold3d.dist
- python314Packages.materialx
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
- python314Packages.openshadinglanguage
- python314Packages.openusd
- python314Packages.pymeshlab
- python314Packages.trimesh
- python314Packages.trimesh.dist
- python314Packages.yourdfpy
- python314Packages.yourdfpy.dist

---

Error logs: `x86_64-linux`

python313Packages.viser
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/aw54p6zhmy3dgs3jcbv0g4p159im5c8c-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/utils.py&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
cp: cannot stat &#x27;yarn.lock&#x27;: No such file or directory</pre>

---

Error logs: `aarch64-darwin`

colmap
<pre>	  7 - controllers/feature_matching_test (Subprocess aborted)
	  8 - controllers/feature_matching_utils_test (Subprocess aborted)
	  9 - controllers/global_pipeline_test (Subprocess aborted)
	 10 - controllers/base_option_manager_test (Subprocess aborted)
	 11 - controllers/option_manager_test (Subprocess aborted)
	 12 - controllers/rotation_averaging_test (Subprocess aborted)
	 13 - controllers/reconstruction_clustering_test (Subprocess aborted)
	 14 - controllers/undistorters_test (Subprocess aborted)
	 15 - controllers/matcher_cache_test (Subprocess aborted)
	 16 - controllers/pairing_test (Subprocess aborted)
	 47 - feature/aliked_test (Subprocess aborted)
	 48 - feature/onnx_matchers_test (Subprocess aborted)
	 49 - feature/extractor_test (Subprocess aborted)
	 50 - feature/index_test (Subprocess aborted)
	 51 - feature/matcher_test (Subprocess aborted)
	 52 - feature/utils_test (Subprocess aborted)
	 53 - feature/sift_test (Subprocess aborted)
	114 - scene/reconstruction_pruning_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
