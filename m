From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.10.0 -> 3.1.11.0
Date: Tue, 10 Mar 2026 02:37:56 +0000
Message-ID: <495487.c4028204031@nixpkgs.nixlore.dev>
In-Reply-To: <495487@nixpkgs.nixlore.dev>
References: <495487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495487#issuecomment-4028204031
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495487`
Commit: `9bdb64436a8f56fc337ca9ffc45c5a7fe26b8387`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- blender
- blendfarm
- exhibit
- f3d
- f3d.man
- openusd
- python313Packages.f3d
- python313Packages.f3d.man
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.openusd

  :white_check_mark: 65 packages built:

- arrow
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
- opengamepadui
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

  :white_check_mark: 23 packages built:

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

---

Error logs: `x86_64-linux`

openusd
<pre>[3195/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/nurbsApproximatingSceneIndex.cpp.o
[3196/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/renderSettingsFilteringSceneIndex.cpp.o
[3197/4361] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/unitTestDelegate.cpp.o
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
[3198/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/lightLinkingSceneIndex.cpp.o
[3199/4361] Building CXX object pxr/usd/plugin/sdrOsl/CMakeFiles/sdrOsl.dir/oslParser.cpp.o
[3200/4361] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/retainedDataSource.cpp.o
[3201/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/velocityMotionResolvingSceneIndex.cpp.o
[3202/4361] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/pinnedCurveExpandingSceneIndex.cpp.o
[3203/4361] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/stage.cpp.o
ninja: build stopped: subcommand failed.</pre>

python314Packages.openusd
<pre>/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/g++ -DARCH_EXPORTS=1 -DAR_EXPORTS=1 -DBOOST_EXPORTS=1 -DBOOST_NO_CXX98_FUNCTION_BASE -DCAMERAUTIL_EXPORTS=1 -DGARCH_EXPORTS=1 -DGEOMUTIL_EXPORTS=1 -DGF_EXPORTS=1 -DGLF_EXPORTS=1 -DGLX_GLXEXT_PROTOTYPES -DGL_GLEXT_PROTOTYPES -DHDAR_EXPORTS=1 -DHDEMBREE_EXPORTS=1 -DHDGP_EXPORTS=1 -DHDMTLX_EXPORTS=1 -DHDSI_EXPORTS=1 -DHDSTORM_EXPORTS=1 -DHDST_EXPORTS=1 -DHDX_EXPORTS=1 -DHD_EXPORTS=1 -DHF_EXPORTS=1 -DHGIGL_EXPORTS=1 -DHGIINTEROP_EXPORTS=1 -DHGI_EXPORTS=1 -DHIOAVIF_EXPORTS=1 -DHIO_EXPORTS=1 -DJS_EXPORTS=1 -DKIND_EXPORTS=1 -DMFB_ALT_PACKAGE_NAME=usdAbc -DMFB_PACKAGE_MODULE=UsdAbc -DMFB_PACKAGE_NAME=usdAbc -DNDR_EXPORTS=1 -DPCP_EXPORTS=1 -DPEGTL_EXPORTS=1 -DPLUG_EXPORTS=1 -DPXOSD_EXPORTS=1 -DPXR_BOOST_PYTHON_NO_PY_SIGNATURES -DPXR_BUILD_LOCATION=usd -DPXR_GL_SUPPORT_ENABLED -DPXR_MATERIALX_SUPPORT_ENABLED -DPXR_OSL_SUPPORT_ENABLED -DPXR_PLUGIN_BUILD_LOCATION=../plugin/usd -DPXR_X11_SUPPORT_ENABLED -DPYTHON_EXPORTS=1 -DSDF_EXPORTS=1 -DSDRGLSLFX_EXPORTS=1 -DSDROSL_EXPORTS=1 -DSDR_EXPORTS=1 -DTF_EXPORTS=1 -DTRACE_EXPORTS=1 -DTS_EXPORTS=1 -DUSDABC_EXPORTS=1 -DUSDAPPUTILS_EXPORTS=1 -DUSDBAKEMTLX_EXPORTS=1 -DUSDDRACO_EXPORTS=1 -DUSDGEOMVALIDATORS_EXPORTS=1 -DUSDGEOM_EXPORTS=1 -DUSDHYDRA_EXPORTS=1 -DUSDIMAGINGGL_EXPORTS=1 -DUSDIMAGING_EXPORTS=1 -DUSDLUX_EXPORTS=1 -DUSDMEDIA_EXPORTS=1 -DUSDMTLX_EXPORTS=1 -DUSDPHYSICSVALIDATORS_EXPORTS=1 -DUSDPHYSICS_EXPORTS=1 -DUSDPROCIMAGING_EXPORTS=1 -DUSDPROC_EXPORTS=1 -DUSDRENDER_EXPORTS=1 -DUSDRIPXRIMAGING_EXPORTS=1 -DUSDRI_EXPORTS=1 -DUSDSEMANTICS_EXPORTS=1 -DUSDSHADERS_EXPORTS=1 -DUSDSHADEVALIDATORS_EXPORTS=1 -DUSDSHADE_EXPORTS=1 -DUSDSKELIMAGING_EXPORTS=1 -DUSDSKELVALIDATORS_EXPORTS=1 -DUSDSKEL_EXPORTS=1 -DUSDUI_EXPORTS=1 -DUSDUTILSVALIDATORS_EXPORTS=1 -DUSDUTILS_EXPORTS=1 -DUSDVALIDATION_EXPORTS=1 -DUSDVOLIMAGING_EXPORTS=1 -DUSDVOL_EXPORTS=1 -DUSD_EXPORTS=1 -DVT_EXPORTS=1 -DWORK_EXPORTS=1 -I/build/source/build/pxr/usd/plugin/usdAbc -I/build/source/pxr/usd/plugin/usdAbc -I/build/source/build/include -I/nix/store/q1kg534ar7nxnif9wwxb92rnm89xik9s-imath-3.2.1/include/Imath -isystem /nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/include/python3.14 -Wall -Wformat-security -pthread -Wno-deprecated -Wno-deprecated-declarations -Wno-unused-local-typedefs -Wno-maybe-uninitialized  -O3 -DNDEBUG -std=c++17 -fPIC -MD -MT pxr/usd/plugin/usdAbc/CMakeFiles/usdAbc.dir/alembicReader.cpp.o -MF pxr/usd/plugin/usdAbc/CMakeFiles/usdAbc.dir/alembicReader.cpp.o.d -o pxr/usd/plugin/usdAbc/CMakeFiles/usdAbc.dir/alembicReader.cpp.o -c /build/source/pxr/usd/plugin/usdAbc/alembicReader.cpp
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
[3389/4282] Building CXX object pxr/usd/usdMtlx/CMakeFiles/usdMtlx.dir/fileFormat.cpp.o
[3390/4282] Building CXX object pxr/usd/usdMtlx/CMakeFiles/usdMtlx.dir/backdoor.cpp.o
[3391/4282] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/basisCurvesTopology.cpp.o
[3392/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/collectionCache.cpp.o
[3393/4282] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/extCompComputeShader.cpp.o
[3394/4282] Building CXX object pxr/usd/usdMtlx/CMakeFiles/usdMtlx.dir/parser.cpp.o
[3395/4282] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/drawItemsCache.cpp.o
[3396/4282] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/basisCurvesComputations.cpp.o
[3397/4282] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/drawBatch.cpp.o
[3398/4282] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/basisCurvesShaderKey.cpp.o
[3399/4282] Building CXX object pxr/usd/usdMtlx/CMakeFiles/usdMtlx.dir/utils.cpp.o
[3400/4282] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/indirectDrawBatch.cpp.o
[3401/4282] Building CXX object pxr/imaging/hdMtlx/CMakeFiles/hdMtlx.dir/hdMtlx.cpp.o
[3402/4282] Building CXX object pxr/usd/usdMtlx/CMakeFiles/usdMtlx.dir/reader.cpp.o
[3403/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceAttribute.cpp.o
[3404/4282] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/codeGen.cpp.o
ninja: build stopped: subcommand failed.</pre>
