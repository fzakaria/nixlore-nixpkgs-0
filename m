From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Fri, 08 May 2026 18:41:35 +0000
Message-ID: <506086.c4408975631@nixpkgs.nixlore.dev>
In-Reply-To: <506086@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#issuecomment-4408975631
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506086`
Commit: `b49e684bd84b8bcb60bc227769130fbac046d10c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- djv

  :x: 7 packages failed to build:

- cura
- olive-editor
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist
- vgmtrans

  :white_check_mark: 126 packages built:

- _64gram
- arrow
- art
- ayugram-desktop
- blender
- blendfarm
- colmap
- colmapWithCuda
- dolphin-emu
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
- kotatogram-desktop
- krita
- krita-plugin-gmic
- krita-unwrapped
- linphonePackages.linphone-desktop
- material-maker
- materialgram
- materialx (python313Packages.materialx)
- meshlab
- minizip-ng
- minizip-ng-compat
- opencolorio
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
- telegram-desktop
- tlrender
- vtk_9_6

---

Error logs: `x86_64-linux`

olive-editor
<pre>/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qstring.h:400:5: note: candidate 4: &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const&#x27;
  400 |     arg(Args &amp;&amp;...args) const
      |     ^~~
/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qstring.h:400:5: note: template argument deduction/substitution failed:
/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qstring.h: In substitution of &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const [with Args = {olive::core::PixelFormat&amp;, int, int}]&#x27;:
/build/source/app/render/videoparams.cpp:229:74:   required from here
  229 |   return QCoreApplication::translate(&quot;VideoParams&quot;, &quot;Unknown (0x%1)&quot;).arg(format, 0, 16);
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qstring.h:400:5: error: no type named &#x27;type&#x27; in &#x27;struct std::enable_if&lt;false, QString&gt;&#x27;
  400 |     arg(Args &amp;&amp;...args) const
      |     ^~~
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/project/save/save.cpp.o
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/render/render.cpp.o
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/taskmanager.cpp.o
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/timeline/timelinecoordinate.cpp.o
[ 68%] Building CXX object app/CMakeFiles/libolive-editor.dir/timeline/timelinemarker.cpp.o
make[2]: *** [app/CMakeFiles/libolive-editor.dir/build.make:4399: app/CMakeFiles/libolive-editor.dir/render/videoparams.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:4762: app/CMakeFiles/libolive-editor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/aw54p6zhmy3dgs3jcbv0g4p159im5c8c-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 1741483796 of file &quot;source/src/viser/py.typed&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;yarn.lock&#x27;: No such file or directory</pre>

vgmtrans
<pre>  error: could not find git for clone of ppmd-populate
Call Stack (most recent call first):
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject.cmake:3080 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!

CMake Error at /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1906 (message):
  CMake step for ppmd failed: 1
Call Stack (most recent call first):
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  lib/minizip-ng/cmake/clone-repo.cmake:52 (FetchContent_MakeAvailable)
  lib/minizip-ng/CMakeLists.txt:366 (clone_repo)

-- Configuring incomplete, errors occurred!</pre>
