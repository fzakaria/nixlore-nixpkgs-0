From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencascade-occt: move 404-ing src to github
Date: Fri, 19 Dec 2025 07:09:26 +0000
Message-ID: <472228.c3673865149@nixpkgs.nixlore.dev>
In-Reply-To: <472228@nixpkgs.nixlore.dev>
References: <472228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472228#issuecomment-3673865149
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472228`
Commit: `f298c41b93421ac6690ce24100ae48045c801fae`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python313Packages.pydicom-seg
- python313Packages.pydicom-seg.dist

  :x: 19 packages failed to build:

- appcsxcad
- bambu-studio
- bambu-studio.debug
- elmerfem
- openems
- orca-slicer
- orca-slicer.debug
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- qcsxcad
- qcsxcad.dev
- rtabmap
- super-slicer (super-slicer-latest)
- super-slicer.debug (super-slicer-latest.debug)
- vtkWithQt6

  :white_check_mark: 172 packages built:

- ants
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- c3d
- cloudcompare
- csxcad
- dune3d
- elastix
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- gmsh
- haskellPackages.opencascade-hs
- haskellPackages.opencascade-hs.doc
- haskellPackages.waterfall-cad
- haskellPackages.waterfall-cad-examples
- haskellPackages.waterfall-cad-examples.doc
- haskellPackages.waterfall-cad-svg
- haskellPackages.waterfall-cad-svg.doc
- haskellPackages.waterfall-cad.doc
- horizon-eda
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- interactive-html-bom
- interactive-html-bom.dist
- itk
- itk_5_2
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- librepcb
- mayo
- mirtk
- mrtrix
- netgen (python313Packages.netgen-mesher)
- nixpkgs-manual
- octavePackages.bim
- octavePackages.dicom
- octavePackages.msh
- opencascade-occt
- opencascade-occt_7_6
- opencascade-occt_7_6_1
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- prusa-slicer
- prusa-slicer.debug
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.gdcm
- python312Packages.gmsh
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.horizon-eda
- python312Packages.ifcopenshell
- python312Packages.itk
- python312Packages.kicad
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.netgen-mesher
- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.pythonocc-core
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vtk
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gdcm
- python313Packages.gmsh
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.horizon-eda
- python313Packages.ifcopenshell
- python313Packages.itk
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.pythonocc-core
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.vtk
- simpleitk
- super-slicer-beta
- super-slicer-beta.debug
- therion
- vtk
- vtk-dicom
- vtk-full

---

Error logs: `x86_64-linux`

bambu-studio
<pre>  451 |     SupportLayer*   get_support_layer(int idx) { return idx&lt;m_support_layers.size()? m_support_layers[idx]:nullptr; }
In file included from /build/source/src/slic3r/GUI/GUI_App.hpp:20,
                 from /build/source/src/slic3r/GUI/Plater.hpp:22:
/build/source/src/slic3r/GUI/UnsavedChangesDialog.hpp: In member function &#x27;std::vector&lt;std::__cxx11::basic_string&lt;char&gt; &gt; Slic3r::GUI::UnsavedChangesDialog::get_selected_options(Slic3r::Preset::Type)&#x27;:
/build/source/src/slic3r/GUI/UnsavedChangesDialog.hpp:369: warning: comparison of integer expressions of different signedness: &#x27;int&#x27; and &#x27;std::vector&lt;Slic3r::GUI::PresetItem&gt;::size_type&#x27; {aka &#x27;long unsigned int&#x27;} [-Wsign-compare]
  369 |         for (int i = 0; i &lt; m_presetitems.size(); i++) {
/build/source/src/slic3r/GUI/UnsavedChangesDialog.hpp: In member function &#x27;std::vector&lt;std::__cxx11::basic_string&lt;char&gt; &gt; Slic3r::GUI::UnsavedChangesDialog::get_selected_options()&#x27;:
/build/source/src/slic3r/GUI/UnsavedChangesDialog.hpp:381: warning: comparison of integer expressions of different signedness: &#x27;int&#x27; and &#x27;std::vector&lt;Slic3r::GUI::PresetItem&gt;::size_type&#x27; {aka &#x27;long unsigned int&#x27;} [-Wsign-compare]
  381 |         for (int i = 0; i &lt; m_presetitems.size(); i++)
[634/635] Linking CXX static library src/slic3r/liblibslic3r_gui.a
[635/635] Linking CXX executable src/bambu-studio; Symlinking the resources directory into the build tree; Symlinking zh_CN language setting to zh_cn; Symlinking pt_BR language setting to pt_BR
FAILED: [code=1] src/bambu-studio
: &amp;&amp; /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -DBOOST_LOG_DYN_LINK -fext-numeric-literals -Wall -Wno-reorder -pthread -O3 -DNDEBUG -Wl,--dependency-file=src/CMakeFiles/BambuStudio.dir/link.d src/CMakeFiles/BambuStudio.dir/BambuStudio.cpp.o -o src/bambu-studio  -Wl,-rpath,:::::::  src/libslic3r/liblibslic3r.a  -ldl  -lstdc++  -lpangoft2-1.0  src/slic3r/liblibslic3r_gui.a  -ldl  src/libslic3r/liblibslic3r.a  src/libnest2d/liblibnest2d.a  src/libslic3r/liblibslic3r.a  src/libnest2d/liblibnest2d.a  src/admesh/libadmesh.a  src/miniz/libminiz_static.a  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_log.so.1.83.0  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_filesystem.so.1.83.0  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_locale.so.1.83.0  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_thread.so.1.83.0  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_regex.so.1.83.0  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_chrono.so.1.83.0  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_atomic.so.1.83.0  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_date_time.so.1.83.0  src/clipper/libclipper.a  src/boost/libnowide.a  src/glu-libtess/libglu-libtess.a  src/qhull/libqhullstatic.a  -lm  src/semver/libsemver.a  /nix/store/h750dcjgraps0d8rb633xxf157i1vndc-onetbb-2022.3.0/lib/libtbbmalloc.so.2.17  src/libslic3r/liblibslic3r_cgal.a  /nix/store/54jkwsavi3fdciqfyjmbilq0jhvv4jga-gmp-with-cxx-6.3.0/lib/libgmpxx.so  /nix/store/88wyx060nmli528bmmg01c61yawybn48-mpfr-4.2.2/lib/libmpfr.so  /nix/store/54jkwsavi3fdciqfyjmbilq0jhvv4jga-gmp-with-cxx-6.3.0/lib/libgmp.so  /nix/store/s8md611ry6w14m4awmgivld52ym8s3b2-libpng-apng-1.6.50/lib/libpng.so  -lTKXDESTEP  -lTKSTEP  -lTKSTEP209  -lTKSTEPAttr  -lTKSTEPBase  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKXCAF.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKXSBase.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKVCAF.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKCAF.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKLCAF.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKCDF.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKV3d.so.7.8.1  -lGL  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKService.so.7.8.1  -lX11  /nix/store/b6rhgkvrwzq0bzfpaw79b60i1bfbhk3w-freetype-2.13.3/lib/libfreetype.so  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKMesh.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKBO.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKPrim.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKHLR.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKShHealing.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKTopAlgo.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKGeomAlgo.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKBRep.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKGeomBase.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKG3d.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKG2d.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKMath.so.7.8.1  /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/libTKernel.so.7.8.1  -lpthread  -lrt  -lstdc++  src/clipper2/libClipper2.a  -lm  src/mcut/libmcut.a  /nix/store/fflpm8xyzp43i6bgqgfi8vyd9p8mbh6y-opencv-4.12.0/lib/libopencv_imgproc.so.4.12.0  /nix/store/fflpm8xyzp43i6bgqgfi8vyd9p8mbh6y-opencv-4.12.0/lib/libopencv_core.so.4.12.0  -lfreetype  -lfontconfig  /nix/store/dl2ypms9k1pfpkig5x5ib9q7nk6p1vmw-openvdb-12.1.0/lib/libopenvdb.so  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_system.so.1.83.0  /nix/store/z26y2b3j3saj0524d5z5pf12dj75aqsy-boost-1.83.0/lib/libboost_iostreams.so.1.83.0  /nix/store/pg47qmnjiwm8kkhyi46qdxyd98j12j6y-ilmbase-2.5.10/lib/libHalf-2_5.so.25.0.7  /nix/store/h750dcjgraps0d8rb633xxf157i1vndc-onetbb-2022.3.0/lib/libtbb.so.12.17  /nix/store/ma44sb2rm00zrn1galzhn0w5cv73adli-nlopt-2.10.0/lib/libnlopt.so  src/imguizmo/libimguizmo.a  src/imgui/libimgui.a  src/minilzo/libminilzo_static.a  /nix/store/2xndiir6rv2nsr9j5d6f7sb8q7b66yrj-glew-2.2.0/lib/libGLEW.so.2.2.0  /nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib/libOpenGL.so  /nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib/libGLX.so  /nix/store/m7qa4qvpsn990jxlk8l0jnr99ibzf014-glu-9.0.3/lib/libGLU.so  /nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib/libEGL.so  /nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib/libGL.so  src/hidapi/libhidapi.a  -ldl  -L/nix/store/y48csc6w87f37csz59syv31ad3djs29w-wxwidgets-3.1.7/lib  -pthread  -L/nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib  -L/nix/store/m7qa4qvpsn990jxlk8l0jnr99ibzf014-glu-9.0.3/lib  -lwx_baseu-3.1  -lwx_gtk3u_core-3.1  -lwx_gtk3u_html-3.1  -lwx_gtk3u_gl-3.1  -lwx_gtk3u_aui-3.1  -lwx_baseu_net-3.1  -lwx_gtk3u_media-3.1  -lwx_gtk3u_webview-3.1  /nix/store/s8md611ry6w14m4awmgivld52ym8s3b2-libpng-apng-1.6.50/lib/libpng.so  /nix/store/l7xwm1f6f3zj2x8jwdbi8gdyfbx07sh7-zlib-1.3.1/lib/libz.so  /nix/store/17djp5v30333dlf5g70i4hs1mb4qlxbd-libtiff-4.7.1/lib/libtiff.so.6.2.0  /nix/store/li2pfjskp7ijvs29bx2077b6ggq42v0k-libjpeg-turbo-3.1.2/lib/libjpeg.so  /nix/store/jnjcxanszfrp8ln69wp0n9s237xbh7bz-expat-2.7.3/lib/libexpat.so  /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/librt.so  /nix/store/3w6v0n3hr9gczwmxkpb89q5jywrkkkas-glfw-3.4/lib/libglfw.so.3.4  /nix/store/l7xwm1f6f3zj2x8jwdbi8gdyfbx07sh7-zlib-1.3.1/lib/libz.so  /nix/store/8idis3j5l13c3x74jl8xly0k4qyk9mx6-curl-8.17.0/lib/libcurl.so  /nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0/lib/libssl.so  /nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0/lib/libcrypto.so  /nix/store/ibgwqf5qna1cy3gc30w27dcjvij60ick-dbus-1.14.10-lib/lib/libdbus-1.so  /nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib/libEGL.so  /nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib/libOpenGL.so  /nix/store/h9grlk1b07l80k6rnmyliawg25bdpsv5-wayland-1.24.0/lib/libwayland-server.so  /nix/store/h9grlk1b07l80k6rnmyliawg25bdpsv5-wayland-1.24.0/lib/libwayland-egl.so  /nix/store/h9grlk1b07l80k6rnmyliawg25bdpsv5-wayland-1.24.0/lib/libwayland-client.so  /nix/store/8idis3j5l13c3x74jl8xly0k4qyk9mx6-curl-8.17.0/lib/libcurl.so  /nix/store/smns0ny2jjfs4vm2y4zv0bdanwx00fdy-ffmpeg-8.0-lib/lib/libavcodec.so  /nix/store/smns0ny2jjfs4vm2y4zv0bdanwx00fdy-ffmpeg-8.0-lib/lib/libswscale.so  /nix/store/smns0ny2jjfs4vm2y4zv0bdanwx00fdy-ffmpeg-8.0-lib/lib/libavutil.so  -lgtk-3  -lgdk-3  -lz  -lpangocairo-1.0  -lpango-1.0  -lharfbuzz  -latk-1.0  -lcairo-gobject  -lcairo  -lgdk_pixbuf-2.0  -lgio-2.0  -lgobject-2.0  -lglib-2.0  -lgstreamer-1.0  -lgstbase-1.0  -lgobject-2.0  -lglib-2.0  -lgstreamer-1.0  -lgstbase-1.0  -lwebkit2gtk-4.1 &amp;&amp; cd /build/source/build/src &amp;&amp; ln -sfn /build/source/resources /build/source/build/src/../resources &amp;&amp; cd /build/source/build/src &amp;&amp; ln -sfn zh_cn /build/source/build/src/../resources/i18n/zh_CN &amp;&amp; cd /build/source/build/src &amp;&amp; ln -sfn pt-BR /build/source/build/src/../resources/i18n/pt_BR
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKXDESTEP: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKSTEP: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKSTEP209: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKSTEPAttr: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKSTEPBase: No such file or directory
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.</pre>

orca-slicer
<pre>    inlined from &#x27;std::vector&lt;_Tp, _Alloc&gt;::const_iterator std::vector&lt;_Tp, _Alloc&gt;::end() const [with _Tp = double; _Alloc = std::allocator&lt;double&gt;]&#x27; at /nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/include/c++/14.3.0/bits/stl_vector.h:917:16,
    inlined from &#x27;bool std::vector&lt;_Tp, _Alloc&gt;::empty() const [with _Tp = double; _Alloc = std::allocator&lt;double&gt;]&#x27; at /nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/include/c++/14.3.0/bits/stl_vector.h:1104:30,
    inlined from &#x27;void Slic3r::ConfigOptionVector&lt;T&gt;::set_at(const Slic3r::ConfigOption*, size_t, size_t) [with T = double]&#x27; at /build/source/src/libslic3r/Config.hpp:425:36,
    inlined from &#x27;Slic3r::CLI::run(int, char**)::&lt;lambda(Slic3r::GUI::PartPlateList&amp;, Slic3r::DynamicPrintConfig&amp;)&gt;&#x27; at /build/source/src/OrcaSlicer.cpp:3243:
/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/include/c++/14.3.0/bits/stl_iterator.h:1068:9: warning: array subscript 2 is outside array bounds of &#x27;Slic3r::ConfigOptionFloat [1]&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Warray-bounds-Warray-bounds=8;;]
 1068 |       : _M_current(__i) { }
      |         ^~~~~~~~~~~~~~~
/build/source/src/OrcaSlicer.cpp: In lambda function:
/build/source/src/OrcaSlicer.cpp:3240: note: at offset 16 into object &#x27;wipe_tower_y&#x27; of size 16
 3240 |                     ConfigOptionFloat wipe_tower_y(wipe_y_option-&gt;get_at(index) + wipe_offset(1));
[100%] Linking CXX executable orca-slicer
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKXDESTEP: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKSTEP: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKSTEP209: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKSTEPAttr: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lTKSTEPBase: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/OrcaSlicer.dir/build.make:188: src/orca-slicer] Error 1
make[1]: *** [CMakeFiles/Makefile2:1423: src/CMakeFiles/OrcaSlicer.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

super-slicer
<pre>
-- Found JPEG: /nix/store/li2pfjskp7ijvs29bx2077b6ggq42v0k-libjpeg-turbo-3.1.2/lib/libjpeg.so (found version &quot;62&quot;)
-- Adding precompiled header pchheader.hpp to target libslic3r.
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
CMake Error at src/occt_wrapper/CMakeLists.txt:22 (find_package):
  Could not find a configuration file for package &quot;OpenCASCADE&quot; that is
  compatible with requested version &quot;7.6.2&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/7mfw1skxbnzn40m85dd47d04m9rhwcpr-opencascade-occt-7.6.2/lib/cmake/opencascade/OpenCASCADEConfig.cmake, version: 7.8.1

-- Configuring incomplete, errors occurred!</pre>

vtkWithQt6
<pre>[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/catalyst/Iocatalyst_CatalystManager.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/catalyst/Iocatalyst_DatabaseIO.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/catalyst/Iocatalyst_Initializer.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/catalyst/Iocatalyst_IOFactory.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/cgns/Iocgns_DatabaseIO.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/cgns/Iocgns_Utils.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/cgns/Iocgns_Initializer.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/cgns/Iocgns_StructuredZoneData.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/cgns/Iocgns_IOFactory.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/exodus/Ioex_BaseDatabaseIO.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/exodus/Ioex_ChangeSet.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/exodus/Ioex_DatabaseIO.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/exodus/Ioex_Internals.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/exodus/Ioex_IOFactory.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/exodus/Ioex_SuperElement.C.o
[ 18%] Building CXX object ThirdParty/ioss/vtkioss/CMakeFiles/ioss.dir/exodus/Ioex_Utils.C.o
[ 18%] Linking CXX shared library ../../../lib/libvtkioss.so
[ 18%] Built target ioss
make[1]: *** [CMakeFiles/Makefile2:6900: Common/Core/CMakeFiles/CommonCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
