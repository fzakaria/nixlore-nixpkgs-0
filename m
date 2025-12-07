From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.7.0 -> 9.7.1
Date: Sun, 07 Dec 2025 07:38:16 +0000
Message-ID: <467270.c3621786292@nixpkgs.nixlore.dev>
In-Reply-To: <467270@nixpkgs.nixlore.dev>
References: <467270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467270#issuecomment-3621786292
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467270`
Commit: `e33a605d6d2bdff9e7be402a4ab1bf11bdfe61e0`

---
### `x86_64-linux`

  :x: 74 packages failed to build:

- ants
- c3d
- cloudcompare
- elastix
- ezminc
- freecad
- gdcm
- itk (itk_5)
- itk_5_2
- mrtrix
- octavePackages.dicom
- otb
- pcl
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.itk
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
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
- python313Packages.gdcm
- python313Packages.itk
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- simpleitk
- vtk-dicom

  :white_check_mark: 268 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- csxcad
- elmerfem
- entwine
- exhibit
- f3d
- f3d.man
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gdal (python313Packages.gdal)
- gdalMinimal
- gmt
- gnudatalanguage
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mirtk
- mysql-workbench
- nominatim
- nominatim.dist
- octavePackages.mapping
- octavePackages.octproj
- openems
- openorienteering-mapper
- osm2pgsql
- osmscout-server
- paraview
- parmmg
- parmmg.dev
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- proj
- proj.dev
- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.gdal
- python312Packages.gdcm
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-stac
- python312Packages.rio-stac.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.basemap
- python313Packages.basemap.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
- qmapshack
- rtabmap
- saga
- spatialite-gui
- spatialite-tools
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- umap
- umap.dist
- valhalla
- vpv
- vtk (vtk_9_5)
- vtk-full
- vtkWithQt6
- xastir
- xygrib

---

Error logs: `x86_64-linux`

freecad
<pre>/build/source/src/Gui/Quarter/Keyboard.cpp:79:1: fatal error: error closing /build/ccbRfnqH.s: No space left on device
   79 | }
      | ^
compilation terminated.
[861/6391] Building CXX object src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/QtCoinCompatibility.cpp.o
FAILED: [code=1] src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/QtCoinCompatibility.cpp.o
/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_DATE_TIME_DYN_LINK -DBOOST_DATE_TIME_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DBOOST_THREAD_DYN_LINK -DBOOST_THREAD_NO_LIB -DBUILD_ADDONMGR -DCMAKE_BUILD_TYPE=\&quot;Release\&quot; -DFMT_SHARED -DFreeCADGui_EXPORTS -DHAVE_CONFIG_H -DHAVE_FREETYPE -DHAVE_OPENGL_EXT -DHAVE_PYSIDE6 -DHAVE_RAPIDJSON -DHAVE_SHIBOKEN6 -DHAVE_TK -DHAVE_XLIB -DNDEBUG -DOCC_CONVERT_SIGNALS -DPYCXX_6_2_COMPATIBILITY -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_PRINTSUPPORT_LIB -DQT_SVGWIDGETS_LIB -DQT_SVG_LIB -DQT_UITOOLS_LIB -DQT_WIDGETS_LIB -DQT_XML_LIB -DSPNAV_FOUND -D_OCC64 -D_USE_3DCONNEXION_SDK -I/build/source/build/src/Gui/FreeCADGui_autogen/include -I/build/source/build -I/build/source/build/src -I/build/source/src -I/build/source/src/Gui -I/build/source/src/Gui/Quarter -I/build/source/build/src/Gui -I/build/source/src/Gui/.. -I/build/source/build/src/Gui/.. -I/build/source/build/src/Gui/Language -I/build/source/build/src/Gui/propertyeditor -I/build/source/build/src/Gui/TaskView -I/build/source/build/src/Gui/Quarter -I/build/source/build/src/Gui/DAGView -isystem /nix/store/wvygw4rf09bx6pibyiy6zwvprx004cfm-eigen-3.4.1/include/eigen3 -isystem /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/include/python3.13 -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtGui -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtDBus -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtOpenGL -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtPrintSupport -isystem /nix/store/2rj1ny1m1ald0mikzivbz0p6qr6clczr-qtsvg-6.10.1/include/QtSvg -isystem /nix/store/2rj1ny1m1ald0mikzivbz0p6qr6clczr-qtsvg-6.10.1/include/QtSvgWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtNetwork -isystem /nix/store/q0v782wajb13g2xh6vypazvcmwlpc1qg-qttools-6.10.1/include/QtUiTools -isystem /nix/store/q0v782wajb13g2xh6vypazvcmwlpc1qg-qttools-6.10.1/include/QtUiPlugin -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtOpenGLWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtXml -isystem /nix/store/j3z7hax7a0q789lx72nqw38ignmiqsj5-shiboken6-6.10.0/shiboken6/include -isystem /nix/store/cvbpdy279k0y2pya1arx452hgwginkq3-pyside6-6.10.0/PySide6/include -isystem /nix/store/cvbpdy279k0y2pya1arx452hgwginkq3-pyside6-6.10.0/PySide6/include/QtCore -isystem /nix/store/cvbpdy279k0y2pya1arx452hgwginkq3-pyside6-6.10.0/PySide6/include/QtGui -isystem /nix/store/cvbpdy279k0y2pya1arx452hgwginkq3-pyside6-6.10.0/PySide6/include/QtWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/mkspecs/linux-g++ -Wall -Wextra -Wno-write-strings  -O3 -DNDEBUG -std=gnu++17 -fPIC -fPIC -MD -MT src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/QtCoinCompatibility.cpp.o -MF src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/QtCoinCompatibility.cpp.o.d -o src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/QtCoinCompatibility.cpp.o -c /build/source/src/Gui/Quarter/QtCoinCompatibility.cpp
/build/source/src/Gui/Quarter/QtCoinCompatibility.cpp:156:1: fatal error: error writing to /build/cci8t2W4.s: No space left on device
  156 | }
      | ^
compilation terminated.
[862/6391] Building CXX object src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/Mouse.cpp.o
FAILED: [code=1] src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/Mouse.cpp.o
/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_DATE_TIME_DYN_LINK -DBOOST_DATE_TIME_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DBOOST_THREAD_DYN_LINK -DBOOST_THREAD_NO_LIB -DBUILD_ADDONMGR -DCMAKE_BUILD_TYPE=\&quot;Release\&quot; -DFMT_SHARED -DFreeCADGui_EXPORTS -DHAVE_CONFIG_H -DHAVE_FREETYPE -DHAVE_OPENGL_EXT -DHAVE_PYSIDE6 -DHAVE_RAPIDJSON -DHAVE_SHIBOKEN6 -DHAVE_TK -DHAVE_XLIB -DNDEBUG -DOCC_CONVERT_SIGNALS -DPYCXX_6_2_COMPATIBILITY -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_PRINTSUPPORT_LIB -DQT_SVGWIDGETS_LIB -DQT_SVG_LIB -DQT_UITOOLS_LIB -DQT_WIDGETS_LIB -DQT_XML_LIB -DSPNAV_FOUND -D_OCC64 -D_USE_3DCONNEXION_SDK -I/build/source/build/src/Gui/FreeCADGui_autogen/include -I/build/source/build -I/build/source/build/src -I/build/source/src -I/build/source/src/Gui -I/build/source/src/Gui/Quarter -I/build/source/build/src/Gui -I/build/source/src/Gui/.. -I/build/source/build/src/Gui/.. -I/build/source/build/src/Gui/Language -I/build/source/build/src/Gui/propertyeditor -I/build/source/build/src/Gui/TaskView -I/build/source/build/src/Gui/Quarter -I/build/source/build/src/Gui/DAGView -isystem /nix/store/wvygw4rf09bx6pibyiy6zwvprx004cfm-eigen-3.4.1/include/eigen3 -isystem /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/include/python3.13 -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtGui -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtDBus -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtOpenGL -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtPrintSupport -isystem /nix/store/2rj1ny1m1ald0mikzivbz0p6qr6clczr-qtsvg-6.10.1/include/QtSvg -isystem /nix/store/2rj1ny1m1ald0mikzivbz0p6qr6clczr-qtsvg-6.10.1/include/QtSvgWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtNetwork -isystem /nix/store/q0v782wajb13g2xh6vypazvcmwlpc1qg-qttools-6.10.1/include/QtUiTools -isystem /nix/store/q0v782wajb13g2xh6vypazvcmwlpc1qg-qttools-6.10.1/include/QtUiPlugin -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtOpenGLWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtXml -isystem /nix/store/j3z7hax7a0q789lx72nqw38ignmiqsj5-shiboken6-6.10.0/shiboken6/include -isystem /nix/store/cvbpdy279k0y2pya1arx452hgwginkq3-pyside6-6.10.0/PySide6/include -isystem /nix/store/cvbpdy279k0y2pya1arx452hgwginkq3-pyside6-6.10.0/PySide6/include/QtCore -isystem /nix/store/cvbpdy279k0y2pya1arx452hgwginkq3-pyside6-6.10.0/PySide6/include/QtGui -isystem /nix/store/cvbpdy279k0y2pya1arx452hgwginkq3-pyside6-6.10.0/PySide6/include/QtWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/mkspecs/linux-g++ -Wall -Wextra -Wno-write-strings  -O3 -DNDEBUG -std=gnu++17 -fPIC -fPIC -MD -MT src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/Mouse.cpp.o -MF src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/Mouse.cpp.o.d -o src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/Mouse.cpp.o -c /build/source/src/Gui/Quarter/Mouse.cpp
/build/source/src/Gui/Quarter/Mouse.cpp:210:1: fatal error: error writing to /build/cccISvFc.s: No space left on device
  210 | }
      | ^
compilation terminated.
[863/6391] Building CXX object src/Gui/CMakeFiles/FreeCADGui.dir/Quarter/Quarter.cpp.o
ninja: build stopped: subcommand failed.</pre>

pcl
<pre>  /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindThreads.cmake:179 (_threads_check_flag_pthread)
  CMakeLists.txt:346 (find_package)

-- Check if compiler accepts -pthread - no
CMake Error at /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find Threads (missing: Threads_FOUND)
Call Stack (most recent call first):
  /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindThreads.cmake:226 (find_package_handle_standard_args)
  CMakeLists.txt:346 (find_package)

-- Configuring incomplete, errors occurred!
CMake Error: Cannot open file for write: /build/source/build/CMakeCache.txt.tmp7c5a4
CMake Error: : System Error: No space left on device
CMake Error: Unable to open cache file for save. /build/source/build/CMakeCache.txt
CMake Error: : System Error: No space left on device
error (ignored): error: chmod &#x27;etc&#x27; in directory &#x27;/nix/store/vh9glvzd5ncc61mp0x4qx9bfrigbxwkr-pcl-1.15.1.drv.chroot&#x27;: No space left on device
error (ignored): error: writing to file: No space left on device</pre>

python312Packages.vtk
<pre>make[2]: *** [CMakeFiles/vtkFiltersFlowPathsPython.dir/build.make:322: CMakeFiles/vtkFiltersFlowPathsPython.dir/CMakeFiles/vtkFiltersFlowPathsPython/vtkLagrangianParticleTrackerPython.cxx.o] Error 1
/build/VTK-9.5.2/build/CMakeFiles/vtkFiltersFlowPathsPython/vtkLagrangianParticlePython.cxx:2131:1: fatal error: error writing to /build/ccaudGhm.s: No space left on device
 2131 | }
      | ^
compilation terminated.
make[2]: *** [CMakeFiles/vtkFiltersFlowPathsPython.dir/build.make:308: CMakeFiles/vtkFiltersFlowPathsPython.dir/CMakeFiles/vtkFiltersFlowPathsPython/vtkLagrangianParticlePython.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:15867: CMakeFiles/vtkFiltersFlowPathsPython.dir/all] Error 2
/build/VTK-9.5.2/Filters/Points/vtkSPHInterpolator.cxx:566:1: fatal error: error writing to /build/cczZsi6a.s: No space left on device
  566 | }
      | ^
compilation terminated.
make[2]: *** [Filters/Points/CMakeFiles/FiltersPoints.dir/build.make:513: Filters/Points/CMakeFiles/FiltersPoints.dir/vtkSPHInterpolator.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:31610: Filters/Points/CMakeFiles/FiltersPoints.dir/all] Error 2
/build/VTK-9.5.2/Testing/Core/vtkTestUtilities.cxx:2136:1: fatal error: error writing to /build/ccwc6r76.s: No space left on device
 2136 | }
      | ^
compilation terminated.
make[2]: *** [Testing/Core/CMakeFiles/TestingCore.dir/build.make:93: Testing/Core/CMakeFiles/TestingCore.dir/vtkTestUtilities.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:23372: Testing/Core/CMakeFiles/TestingCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python313Packages.gdcm
<pre>

-- Check if compiler accepts -pthread - no
CMake Error at /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find Threads (missing: Threads_FOUND)
Call Stack (most recent call first):
  /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindThreads.cmake:226 (find_package_handle_standard_args)
  /nix/store/hnyqxm2khf6h0vz1ij7i2kgl4mq8jcdl-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:121 (find_package)
  /nix/store/hnyqxm2khf6h0vz1ij7i2kgl4mq8jcdl-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  CMakeLists.txt:661 (find_package)

-- Configuring incomplete, errors occurred!
CMake Error: Cannot open file for write: /build/source/build/CMakeCache.txt.tmp04ab3
CMake Error: : System Error: No space left on device
CMake Error: Unable to open cache file for save. /build/source/build/CMakeCache.txt
CMake Error: : System Error: No space left on device
error (ignored): error: chmod &#x27;etc&#x27; in directory &#x27;/nix/store/wb3ks7h3vx4hh4jnrbjl04ljph3xgs10-python-gdcm-3.2.1.drv.chroot&#x27;: No space left on device
error (ignored): error: writing to file: No space left on device</pre>

python313Packages.opencv4Full
<pre>cp: cannot create directory &#x27;/build/source/opencv_contrib/shape&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/signal&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/stereo&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/structured_light&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/superres&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/surface_matching&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/text&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/tracking&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/videostab&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/viz&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/wechat_qrcode&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/xfeatures2d&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/ximgproc&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/xobjdetect&#x27;: No space left on device
cp: cannot create directory &#x27;/build/source/opencv_contrib/xphoto&#x27;: No space left on device
cp: setting permissions for &#x27;/build/source/opencv_contrib&#x27;: No space left on device
error (ignored): error: chmod &#x27;etc&#x27; in directory &#x27;/nix/store/if2dsdbpiz20bg10zgks4l4k0b9nmq34-opencv-4.12.0.drv.chroot&#x27;: No space left on device
error (ignored): error: writing to file: No space left on device
error (ignored): error: writing to file: No space left on device
error (ignored): error: writing to file: No space left on device</pre>
