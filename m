From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.3 -> 3.12.4
Date: Tue, 28 Apr 2026 01:33:43 +0000
Message-ID: <513128.c4331709827@nixpkgs.nixlore.dev>
In-Reply-To: <513128@nixpkgs.nixlore.dev>
References: <513128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513128#issuecomment-4331709827
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513128`
Commit: `a35af4e928ee9156ee4156450ad182f4565122bf`

---
### `x86_64-linux`

  :x: 68 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- cloudcompare
- elmerfem
- freecad
- gplates
- mapnik
- mirtk
- openems
- optiland
- osmscout-server
- paraview
- parmmg
- parmmg.dev
- pcl
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.optiland
- python313Packages.optiland.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.vtk
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- qcsxcad
- qcsxcad.dev
- qgis
- qgis.man
- rtabmap
- umap
- umap.dist
- vtk-full
- vtkWithQt6
- vtk_9_6

  :white_check_mark: 256 packages built:

- ants
- c3d
- csxcad
- elastix
- entwine
- exhibit
- ezminc
- f3d
- f3d.man
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mapcache
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mrtrix
- mysql-workbench
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
- openorienteering-mapper
- otb
- overturemaps
- overturemaps.dist
- pdal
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
- pyspread
- pyspread.dist
- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.gdcm
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.itk
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.fiona
- python314Packages.fiona.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.gdal
- python314Packages.gdcm
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.itk
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.optiland
- python314Packages.optiland.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.vtk
- python314Packages.wktutils
- python314Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis-ltr
- qgis-ltr.man
- qmapshack
- saga
- simpleitk
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv
- vtk (vtk_9_5)
- vtk-dicom

---

Error logs: `x86_64-linux`

gplates
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/w5q9xah926s4ipz0j8v6ll9b81jny7rr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/w5q9xah926s4ipz0j8v6ll9b81jny7rr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  src/CMakeLists.txt:203 (find_package)

-- Configuring incomplete, errors occurred!</pre>

mapnik
<pre>[ 51%] Building CXX object CMakeFiles/mapnik.dir/src/cairo/process_polygon_pattern_symbolizer.cpp.o
[ 51%] Building CXX object CMakeFiles/mapnik.dir/src/cairo/process_polygon_symbolizer.cpp.o
[ 52%] Building CXX object CMakeFiles/mapnik.dir/src/cairo/process_raster_symbolizer.cpp.o
[ 52%] Building CXX object CMakeFiles/mapnik.dir/src/cairo/process_text_symbolizer.cpp.o
[ 52%] Building CXX object CMakeFiles/mapnik.dir/src/jpeg_reader.cpp.o
[ 52%] Building CXX object CMakeFiles/mapnik.dir/src/png_reader.cpp.o
[ 53%] Building CXX object CMakeFiles/mapnik.dir/src/tiff_reader.cpp.o
[ 53%] Building CXX object CMakeFiles/mapnik.dir/src/webp_reader.cpp.o
[ 53%] Building CXX object CMakeFiles/mapnik.dir/src/webp_io.cpp.o
[ 53%] Building CXX object CMakeFiles/mapnik.dir/src/avif_reader.cpp.o
[ 54%] Building CXX object CMakeFiles/mapnik.dir/src/grid/grid_renderer.cpp.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [CMakeFiles/mapnik.dir/build.make:695: CMakeFiles/mapnik.dir/src/marker_helpers.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [CMakeFiles/mapnik.dir/build.make:2137: CMakeFiles/mapnik.dir/src/text/symbolizer_helpers.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1651: CMakeFiles/mapnik.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

mirtk
<pre>[ 43%] Building CXX object Applications/src/CMakeFiles/subdivide-brain-image.dir/subdivide-brain-image.cc.o
[ 43%] Built target reflect-image
[ 44%] Building CXX object Modules/Transformation/src/CMakeFiles/LibTransformation.dir/VolumePreservationConstraint.cc.o
[ 44%] Building CXX object Applications/src/CMakeFiles/detect-cardiac-phases.dir/detect-cardiac-phases.cc.o
[ 44%] Linking CXX executable ../../lib/tools/smooth-image
[ 44%] Building CXX object Applications/src/CMakeFiles/auto-contrast.dir/auto-contrast.cc.o
[ 45%] Linking CXX executable ../../lib/tools/resample-image
[ 45%] Built target smooth-image
[ 45%] Built target resample-image
[ 45%] Linking CXX executable ../../lib/tools/detect-cardiac-phases
[ 45%] Linking CXX executable ../../lib/tools/auto-contrast
[ 45%] Built target detect-cardiac-phases
[ 45%] Built target auto-contrast
[ 45%] Linking CXX executable ../../lib/tools/subdivide-brain-image
[ 45%] Built target subdivide-brain-image
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Modules/Transformation/src/CMakeFiles/LibTransformation.dir/build.make:471: Modules/Transformation/src/CMakeFiles/LibTransformation.dir/RegisteredImage.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2281: Modules/Transformation/src/CMakeFiles/LibTransformation.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

osmscout-server
<pre>g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/arf5yj9308arj6i25z1nql0iwx769ica-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/zx36ir14l3siy4g7vhj8p1rrr5pg99x0-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_mapmanager.o moc_mapmanager.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/arf5yj9308arj6i25z1nql0iwx769ica-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/zx36ir14l3siy4g7vhj8p1rrr5pg99x0-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_modulechecker.o moc_modulechecker.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/arf5yj9308arj6i25z1nql0iwx769ica-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/zx36ir14l3siy4g7vhj8p1rrr5pg99x0-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_servercontroller.o moc_servercontroller.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/arf5yj9308arj6i25z1nql0iwx769ica-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/zx36ir14l3siy4g7vhj8p1rrr5pg99x0-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_serverdbusroot.o moc_serverdbusroot.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/arf5yj9308arj6i25z1nql0iwx769ica-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/zx36ir14l3siy4g7vhj8p1rrr5pg99x0-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_systemdservice.o moc_systemdservice.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/arf5yj9308arj6i25z1nql0iwx769ica-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/zx36ir14l3siy4g7vhj8p1rrr5pg99x0-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_trackdbusservice.o moc_trackdbusservice.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/arf5yj9308arj6i25z1nql0iwx769ica-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/zx36ir14l3siy4g7vhj8p1rrr5pg99x0-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_filemodel.o moc_filemodel.cpp
In file included from src/fileselector/filemodel.h:36,
                 from moc_filemodel.cpp:10:
src/fileselector/statfileinfo.h: In member function &#x27;QDateTime StatFileInfo::created() const&#x27;:
src/fileselector/statfileinfo.h:101:58: warning: &#x27;QDateTime QFileInfo::created() const&#x27; is deprecated: Use either birthTime() or metadataChangeTime() [-Wdeprecated-declarations]
  101 |     QDateTime created() const { return m_fileInfo.created(); }
      |                                        ~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore/QFileInfo:1,
                 from src/fileselector/statfileinfo.h:36:
/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore/qfileinfo.h:139:15: note: declared here
  139 |     QDateTime created() const;
      |               ^~~~~~~
g++ -Wl,-O1 -Wl,-rpath,/nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib -Wl,-rpath-link,/nix/store/7anslfrg3vj73mgxvhl6nb0dgzflx1dv-qtquickcontrols2-5.15.18/lib -Wl,-rpath-link,/nix/store/3py4jwxhj55j2d4lbq6sfc1634pqaply-qtdeclarative-5.15.18/lib -Wl,-rpath-link,/nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib -o osmscout-server-gui src/geomaster.o src/infohub.o src/logger.o src/main.o src/appsettings.o src/mapmanager.o src/modulechecker.o src/servercontroller.o src/serverdbusroot.o src/systemdservice.o src/trackdbusservice.o src/fileselector/filemodel.o src/fileselector/statfileinfo.o qrc_qml_main.o qrc_icons.o qrc_qml_kirigami.o qrc_qmake_qmake_qm_files.o moc_appsettings.o moc_geomaster.o moc_infohub.o moc_logger.o moc_mapmanager.o moc_modulechecker.o moc_servercontroller.o moc_serverdbusroot.o moc_systemdservice.o moc_trackdbusservice.o moc_filemodel.o   -L/nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib /nix/store/7anslfrg3vj73mgxvhl6nb0dgzflx1dv-qtquickcontrols2-5.15.18/lib/libQt5QuickControls2.so /nix/store/3py4jwxhj55j2d4lbq6sfc1634pqaply-qtdeclarative-5.15.18/lib/libQt5Quick.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5Widgets.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5Gui.so /nix/store/3py4jwxhj55j2d4lbq6sfc1634pqaply-qtdeclarative-5.15.18/lib/libQt5QmlModels.so /nix/store/3py4jwxhj55j2d4lbq6sfc1634pqaply-qtdeclarative-5.15.18/lib/libQt5Qml.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5Network.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5DBus.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5Core.so -lGL -pthread
make[1]: Leaving directory &#x27;/build/source/gui&#x27;</pre>

pcl
<pre>[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/our_cvfh.cpp.o
[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/crh.cpp.o
[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/don.cpp.o
[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/fpfh.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/from_meshes.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/gasd.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/gfpfh.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/intensity_gradient.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/intensity_spin.cpp.o
[ 63%] Building CXX object features/CMakeFiles/pcl_features.dir/src/linear_least_squares_normal.cpp.o
[ 63%] Building CXX object features/CMakeFiles/pcl_features.dir/src/moment_invariants.cpp.o
[ 63%] Building CXX object features/CMakeFiles/pcl_features.dir/src/moment_of_inertia_estimation.cpp.o
[ 63%] Building CXX object features/CMakeFiles/pcl_features.dir/src/narf.cpp.o
[ 63%] Building CXX object features/CMakeFiles/pcl_features.dir/src/normal_3d.cpp.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [features/CMakeFiles/pcl_features.dir/build.make:121: features/CMakeFiles/pcl_features.dir/src/multiscale_feature_persistence.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1476: features/CMakeFiles/pcl_features.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python313Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...0250e50&gt;, ...] == [&lt;cartopy.mpl...0250e50&gt;, ...]
FAILED tests/mpl/test_images.py::test_imshow - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_stock_img - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_pil_Image - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_background_img - Failed: Error: Image files did not match.
FAILED tests/mpl/test_mpl_integration.py::test_cursor_values - AssertionError: assert b&#x27;-181.5, 50 ... 178.500000E)&#x27; == b&#x27;-181.5, 50 ... 1...
FAILED tests/mpl/test_pseudo_color.py::test_pcolormesh_datalim - AssertionError:
FAILED tests/mpl/test_set_extent.py::test_extents - AssertionError:
FAILED tests/mpl/test_set_extent.py::test_get_extent - AssertionError:
FAILED tests/mpl/test_ticker.py::test_LatitudeFormatter_mercator - AssertionError: assert [&#x27;79.8166°S&#x27;,....7746°N&#x27;, ...] == [&#x27;80°S&#x27;, &#x27;60°..., ...
FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_y_domain - AssertionError:
FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_xy_domain_corner - AssertionError:
FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[InterruptedGoodeHomolosine] - assert 3148724.315906706 == nan ± ???
FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[Mollweide] - assert 0.0 == nan ± ???
FAILED tests/test_polygon.py::TestMisc::test_tiny_point_between_boundary_points - AssertionError: Got area 85832.84574015415, expecting ~81336
FAILED tests/test_vector_transform.py::Test_vector_scalar_to_grid::test_with_transform - AssertionError:
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 83.94s (0:01:23) =</pre>

python313Packages.vtk
<pre>[ 39%] Generating Python wrapper sources for vtkImageSkeleton2D
[ 39%] Generating Python wrapper sources for vtkImageThresholdConnectivity
[ 39%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageConnectivityFilterPython.cxx.o
[ 39%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageConnectorPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageContinuousDilate3DPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageContinuousErode3DPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageDilateErode3DPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageIslandRemoval2DPython.cxx.o
[ 40%] Linking CXX shared module lib/python3.13/site-packages/vtkmodules/vtkImagingGeneral.cpython-313-x86_64-linux-gnu.so
[ 40%] Built target vtkImagingGeneralPython
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageNonMaximumSuppressionPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageOpenClose3DPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageSeedConnectivityPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageSkeleton2DPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPython/vtkImageThresholdConnectivityPython.cxx.o
[ 40%] Building CXX object CMakeFiles/vtkImagingMorphologicalPython.dir/CMakeFiles/vtkImagingMorphologicalPythonPython/vtkImagingMorphologicalPythonInit.cxx.o
[ 40%] Linking CXX shared module lib/python3.13/site-packages/vtkmodules/vtkImagingMorphological.cpython-313-x86_64-linux-gnu.so
[ 40%] Built target vtkImagingMorphologicalPython
make[1]: *** [CMakeFiles/Makefile2:17934: Filters/Core/CMakeFiles/FiltersCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python314Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...b74c0c0&gt;, ...] == [&lt;cartopy.mpl...b74c0c0&gt;, ...]
FAILED tests/mpl/test_images.py::test_imshow - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_stock_img - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_pil_Image - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_background_img - Failed: Error: Image files did not match.
FAILED tests/mpl/test_mpl_integration.py::test_cursor_values - AssertionError: assert b&#x27;-181.5, 50 ... 178.500000E)&#x27; == b&#x27;-181.5, 50 ... 1...
FAILED tests/mpl/test_pseudo_color.py::test_pcolormesh_datalim - AssertionError:
FAILED tests/mpl/test_set_extent.py::test_extents - AssertionError:
FAILED tests/mpl/test_set_extent.py::test_get_extent - AssertionError:
FAILED tests/mpl/test_ticker.py::test_LatitudeFormatter_mercator - AssertionError: assert [&#x27;79.8166°S&#x27;,....7746°N&#x27;, ...] == [&#x27;80°S&#x27;, &#x27;60°..., ...
FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_y_domain - AssertionError:
FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_xy_domain_corner - AssertionError:
FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[InterruptedGoodeHomolosine] - assert 3148724.315906706 == nan ± ???
FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[Mollweide] - assert 0.0 == nan ± ???
FAILED tests/test_polygon.py::TestMisc::test_tiny_point_between_boundary_points - AssertionError: Got area 85832.84574015415, expecting ~81336
FAILED tests/test_vector_transform.py::Test_vector_scalar_to_grid::test_with_transform - AssertionError:
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 102.24s (0:01:42) =</pre>

vtk-full
<pre>[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkIndexedArrayInstantiate_short.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkIndexedImplicitBackendInstantiate_short.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkSOADataArrayTemplateInstantiate_short.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkStdFunctionArrayInstantiate_short.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointBackendInstantiate_short.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointArrayInstantiate_short.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkTypedDataArrayInstantiate_short.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkAffineArrayInstantiate_signed_char.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkAffineImplicitBackendInstantiate_signed_char.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkCompositeArrayInstantiate_signed_char.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkCompositeImplicitBackendInstantiate_signed_char.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkConstantArrayInstantiate_signed_char.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkConstantImplicitBackendInstantiate_signed_char.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkIndexedArrayInstantiate_signed_char.cxx.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Common/Core/CMakeFiles/CommonCore.dir/build.make:3117: Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointArrayInstantiate_long.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:18625: Common/Core/CMakeFiles/CommonCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

vtkWithQt6
<pre>[ 75%] Built target RenderingVolume
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkParticleReader.cxx.o
[ 75%] Building CXX object Filters/Parallel/CMakeFiles/FiltersParallel.dir/vtkTransmitStructuredGridPiece.cxx.o
[ 75%] Building CXX object Filters/Parallel/CMakeFiles/FiltersParallel.dir/vtkTransmitUnstructuredGridPiece.cxx.o
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkProStarReader.cxx.o
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkPTSReader.cxx.o
[ 75%] Linking CXX shared library ../../lib/libvtkFiltersParallel.so
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkSTLReader.cxx.o
[ 75%] Built target FiltersParallel
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkSTLWriter.cxx.o
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkTecplotReader.cxx.o
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkWindBladeReader.cxx.o
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkGLTFDocumentLoaderInternals.cxx.o
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkGLTFWriterUtils.cxx.o
[ 75%] Building CXX object IO/Geometry/CMakeFiles/IOGeometry.dir/vtkGLTFUtils.cxx.o
[ 75%] Linking CXX shared library ../../lib/libvtkRenderingAnnotation.so
[ 75%] Built target RenderingAnnotation
[ 75%] Linking CXX shared library ../../lib/libvtkIOGeometry.so
[ 75%] Built target IOGeometry
make: *** [Makefile:136: all] Error 2</pre>

vtk_9_6
<pre>[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkScalarsToColorsSerDesHelper.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkStringArraySerDesHelper.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkVariantArraySerDesHelper.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkVariantSerDesHelper.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_char.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_double.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_float.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_int.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_long.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_long_long.cxx.o
[ 16%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_short.cxx.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Common/Core/CMakeFiles/CommonCore.dir/build.make:2928: Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_short.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Common/Core/CMakeFiles/CommonCore.dir/build.make:2914: Common/Core/CMakeFiles/CommonCore.dir/vtkArrayBulkInstantiate_long_long.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:6929: Common/Core/CMakeFiles/CommonCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
