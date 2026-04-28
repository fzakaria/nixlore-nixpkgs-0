From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.3 -> 3.12.4
Date: Tue, 28 Apr 2026 07:30:16 +0000
Message-ID: <513128.c4333208536@nixpkgs.nixlore.dev>
In-Reply-To: <513128@nixpkgs.nixlore.dev>
References: <513128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513128#issuecomment-4333208536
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

  :x: 31 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- gplates
- osmscout-server
- paraview
- parmmg
- parmmg.dev
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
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
- umap
- umap.dist
- vtk-full

  :white_check_mark: 293 packages built:

- ants
- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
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
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mirtk
- mrtrix
- mysql-workbench
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
- openems
- openorienteering-mapper
- optiland
- otb
- overturemaps
- overturemaps.dist
- pcl
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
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
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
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
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.itk
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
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
- python313Packages.optiland
- python313Packages.optiland.dist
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
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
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
- python313Packages.vtk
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
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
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
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
- qgis-ltr.man
- qgis.man
- qmapshack
- rtabmap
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
- vtkWithQt6
- vtk_9_6

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>        133 - render_old_sock_memcached_custom (Timeout)
        134 - render_old_config_sock_memcached_custom (Timeout)
        135 - render_old_config_timestamp_sock_memcached_custom (Timeout)
        146 - render_expired_tcp_memcached_custom (Timeout)
        147 - render_expired_config_tcp_memcached_custom (Timeout)
        150 - render_list_tcp_memcached_custom (Timeout)
        151 - render_list_config_tcp_memcached_custom (Timeout)
        152 - render_list_stdin_tcp_memcached_custom (Timeout)
        153 - render_list_stdin_config_tcp_memcached_custom (Timeout)
        154 - render_old_tcp_memcached_custom (Timeout)
        155 - render_old_config_tcp_memcached_custom (Timeout)
        156 - render_old_config_timestamp_tcp_memcached_custom (Timeout)
        219 - render_expired_sock_memcached_default (Timeout)
        220 - render_expired_config_sock_memcached_default (Timeout)
        223 - render_list_sock_memcached_default (Timeout)
        224 - render_list_config_sock_memcached_default (Timeout)
        225 - render_list_stdin_sock_memcached_default (Timeout)
        226 - render_list_stdin_config_sock_memcached_default (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 120.25s (0:02:00) =</pre>

python314Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...b7480c0&gt;, ...] == [&lt;cartopy.mpl...b7480c0&gt;, ...]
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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 108.49s (0:01:48) =</pre>
