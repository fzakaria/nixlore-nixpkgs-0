From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.11.0 -> 3.1.12.0
Date: Sun, 05 Apr 2026 14:19:44 +0000
Message-ID: <505661.c4188961083@nixpkgs.nixlore.dev>
In-Reply-To: <505661@nixpkgs.nixlore.dev>
References: <505661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505661#issuecomment-4188961083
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

  :x: 11 packages failed to build:

- exhibit
- f3d
- f3d.man
- opengamepadui
- openusd
- python313Packages.f3d
- python313Packages.f3d.man
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.openusd
- vtk_9_6

  :white_check_mark: 66 packages built:

- arrow
- blender
- blendfarm
- colmap
- colmapWithCuda
- embree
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
- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)
- openshadinglanguage (python313Packages.openshadinglanguage)
- pixelorama
- python313Packages.openusd
- python313Packages.pymeshlab
- python314Packages.materialx
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
- python314Packages.openshadinglanguage
- python314Packages.pymeshlab

---
### `aarch64-darwin`

  :white_check_mark: 24 packages built:

- colmap
- embree
- f3d
- materialx (python313Packages.materialx)
- meshlab
- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)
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

---

Error logs: `x86_64-linux`

opengamepadui
<pre>   --&gt; /build/cargo-deps-vendor/source-registry-0/godot-core-0.3.4/src/private.rs:339:36
    |
336 |     unsafe fn push_function(&amp;mut self, function: &amp;dyn Fn() -&gt; String) {
    |                                                  - let&#x27;s call the lifetime of this reference `&#x27;1`
...
339 |         let function = function as *const (dyn Fn() -&gt; String + &#x27;static);
    |                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ type annotation requires that `&#x27;1` must outlive `&#x27;static`
    |
note: raw pointer casts of trait objects cannot extend lifetimes
   --&gt; /build/cargo-deps-vendor/source-registry-0/godot-core-0.3.4/src/private.rs:339:24
    |
339 |         let function = function as *const (dyn Fn() -&gt; String + &#x27;static);
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    = note: this was previously accepted by the compiler but was changed recently
    = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

error: could not compile `godot-core` (lib) due to 1 previous error
make[1]: *** [Makefile:48: ../addons/core/bin/libopengamepadui-core.linux.template_debug.x86_64.so] Error 101
make[1]: Leaving directory &#x27;/build/source/extensions&#x27;
make: *** [Makefile:164: addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 2</pre>

openusd
<pre>[3174/4361] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/timeSampleArray.cpp.o
[3175/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/extComputationDependencySceneIndex.cpp.o
[3176/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/extComputationPrimvarPruningSceneIndex.cpp.o
[3177/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/implicitSurfaceSceneIndex.cpp.o
[3178/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/lightLinkingSceneIndex.cpp.o
[3179/4361] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/retainedDataSource.cpp.o
[3180/4361] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/unitTestDelegate.cpp.o
In file included from /build/source/pxr/imaging/hd/unitTestDelegate.cpp:7:
In member function ‘pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer&amp; pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer::operator=(pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer&amp;&amp;)’,
    inlined from ‘void pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::AddInstancer(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::GfMatrix4f&amp;)’ at /build/source/pxr/imaging/hd/unitTestDelegate.cpp:338:34:
/build/source/pxr/imaging/hd/unitTestDelegate.h:477:12: warning: ‘&lt;anonymous&gt;.pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer::rootTransform’ is used uninitialized [-Wuninitialized]
  477 |     struct _Instancer {
      |            ^~~~~~~~~~
/build/source/pxr/imaging/hd/unitTestDelegate.cpp: In member function ‘void pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::AddInstancer(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::GfMatrix4f&amp;)’:
/build/source/pxr/imaging/hd/unitTestDelegate.cpp:338:34: note: ‘&lt;anonymous&gt;’ declared here
  338 |     _instancers[id] = _Instancer();
      |                                  ^
[3181/4361] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/crateFile.cpp.o
[3182/4361] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/stage.cpp.o
ninja: build stopped: subcommand failed.</pre>

python314Packages.openusd
<pre>[2981/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flattenedDataSourceProvider.cpp.o
[2982/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flattenedOverlayDataSourceProvider.cpp.o
[2983/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/geomSubset.cpp.o
[2984/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/dirtyList.cpp.o
[2985/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/extentSchema.cpp.o
[2986/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/dependencyForwardingSceneIndex.cpp.o
[2987/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/extComputationSchema.cpp.o
[2988/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flattenedDataSourceProviders.cpp.o
[2989/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/extComputation.cpp.o
[2990/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flattenedVisibilityDataSourceProvider.cpp.o
[2991/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/engine.cpp.o
[2992/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/extComputationUtils.cpp.o
[2993/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flattenedXformDataSourceProvider.cpp.o
[2994/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flattenedPrimvarsDataSourceProvider.cpp.o
[2995/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flattenedPurposeDataSourceProvider.cpp.o
[2996/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flatNormals.cpp.o
[2997/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flatteningSceneIndex.cpp.o
[2998/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/crateFile.cpp.o
[2999/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/stage.cpp.o
ninja: build stopped: subcommand failed.</pre>
