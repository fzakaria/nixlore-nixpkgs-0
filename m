From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.7.1 -> 9.8.0
Date: Mon, 06 Apr 2026 21:49:34 +0000
Message-ID: <498606.c4195203390@nixpkgs.nixlore.dev>
In-Reply-To: <498606@nixpkgs.nixlore.dev>
References: <498606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498606#issuecomment-4195203390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498606`
Commit: `b6300674121d5cf4b917fddca4fd0e9d21302949`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- gplates
- openems
- osmscout-server
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.opensfm
- python314Packages.opensfm.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist

  :white_check_mark: 327 packages built:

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
- gnudatalanguage
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- howdy
- itk (itk_5)
- itk_5_2
- libgeotiff
- libgeotiff.dev
- liblas
- librasterlite2
- libspatialite
- libspatialite.dev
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
- nominatim
- nominatim.dist
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
- octavePackages.octproj
- openorienteering-mapper
- osm2pgsql
- ossim
- otb
- overturemaps
- overturemaps.dist
- paraview
- parmmg
- parmmg.dev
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
- proj
- proj.dev
- py3dtiles (python313Packages.py3dtiles)
- py3dtiles.dist (python313Packages.py3dtiles.dist)
- python313Packages.basemap
- python313Packages.basemap.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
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
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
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
- python313Packages.pyproj
- python313Packages.pyproj.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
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
- python314Packages.basemap
- python314Packages.basemap.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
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
- python314Packages.labelbox
- python314Packages.labelbox.dist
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
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.py3dtiles
- python314Packages.py3dtiles.dist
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
- python314Packages.pyproj
- python314Packages.pyproj.dist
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
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6
- xastir
- xygrib

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>         13 - render_expired_sock_file (Timeout)
         14 - render_expired_config_sock_file (Timeout)
         17 - render_list_sock_file (Timeout)
         18 - render_list_config_sock_file (Timeout)
         19 - render_list_stdin_sock_file (Timeout)
         20 - render_list_stdin_config_sock_file (Timeout)
         21 - render_old_sock_file (Timeout)
         22 - render_old_config_sock_file (Timeout)
         23 - render_old_config_timestamp_sock_file (Timeout)
         34 - render_expired_tcp_file (Timeout)
         35 - render_expired_config_tcp_file (Timeout)
         38 - render_list_tcp_file (Timeout)
         39 - render_list_config_tcp_file (Timeout)
         40 - render_list_stdin_tcp_file (Timeout)
         41 - render_list_stdin_config_tcp_file (Timeout)
         42 - render_old_tcp_file (Timeout)
         43 - render_old_config_tcp_file (Timeout)
         44 - render_old_config_timestamp_tcp_file (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

gplates
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/nhhlyiz7cmairzzwbzk0sp1zq8vlk6d4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/nhhlyiz7cmairzzwbzk0sp1zq8vlk6d4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/q800b7nrqa8csf2gcds2i83w1icsda5w-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  src/CMakeLists.txt:203 (find_package)

-- Configuring incomplete, errors occurred!</pre>

openems
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/jnaam8l47051mrm2wvqgr6nhn7gx06fx-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/jnaam8l47051mrm2wvqgr6nhn7gx06fx-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/q800b7nrqa8csf2gcds2i83w1icsda5w-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:128 (find_package)

-- Configuring incomplete, errors occurred!</pre>

osmscout-server
<pre>g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/04xwlm6fjzbvj6379rz50qwmcd9a2lhs-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/m19smbn4mbgk48ry2k23m5a6kx3yq69z-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtGui -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_mapmanager.o moc_mapmanager.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/04xwlm6fjzbvj6379rz50qwmcd9a2lhs-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/m19smbn4mbgk48ry2k23m5a6kx3yq69z-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtGui -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_modulechecker.o moc_modulechecker.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/04xwlm6fjzbvj6379rz50qwmcd9a2lhs-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/m19smbn4mbgk48ry2k23m5a6kx3yq69z-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtGui -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_servercontroller.o moc_servercontroller.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/04xwlm6fjzbvj6379rz50qwmcd9a2lhs-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/m19smbn4mbgk48ry2k23m5a6kx3yq69z-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtGui -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_serverdbusroot.o moc_serverdbusroot.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/04xwlm6fjzbvj6379rz50qwmcd9a2lhs-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/m19smbn4mbgk48ry2k23m5a6kx3yq69z-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtGui -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_systemdservice.o moc_systemdservice.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/04xwlm6fjzbvj6379rz50qwmcd9a2lhs-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/m19smbn4mbgk48ry2k23m5a6kx3yq69z-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtGui -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_trackdbusservice.o moc_trackdbusservice.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSERVER_EXE=\&quot;/nix/store/04xwlm6fjzbvj6379rz50qwmcd9a2lhs-osmscout-server-3.1.5/bin/osmscout-server\&quot; -DIS_QTCONTROLS_QT -DQT_DEPRECATED_WARNINGS -DQT_NO_WARNING_OUTPUT -DQT_NO_DEBUG_OUTPUT -DAPP_NAME=\&quot;osmscout-server\&quot; -DAPP_VERSION=\&quot;3.1.0\&quot; -DTRANSLATION_FOLDER=\&quot;:/i18n\&quot; -DQT_NO_DEBUG -DQT_QUICKCONTROLS2_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -Isrc/fileselector -I/nix/store/m19smbn4mbgk48ry2k23m5a6kx3yq69z-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtGui -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/gwiaqd0lrqb4c43nzf2xpr058y3fx5vb-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtDBus -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_filemodel.o moc_filemodel.cpp
In file included from src/fileselector/filemodel.h:36,
                 from moc_filemodel.cpp:10:
src/fileselector/statfileinfo.h: In member function &#x27;QDateTime StatFileInfo::created() const&#x27;:
src/fileselector/statfileinfo.h:101:58: warning: &#x27;QDateTime QFileInfo::created() const&#x27; is deprecated: Use either birthTime() or metadataChangeTime() [-Wdeprecated-declarations]
  101 |     QDateTime created() const { return m_fileInfo.created(); }
      |                                        ~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore/QFileInfo:1,
                 from src/fileselector/statfileinfo.h:36:
/nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore/qfileinfo.h:139:15: note: declared here
  139 |     QDateTime created() const;
      |               ^~~~~~~
g++ -Wl,-O1 -Wl,-rpath,/nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib -Wl,-rpath-link,/nix/store/gviqxiqnl2514k8hwa2ap3nvbm1mh7z5-qtquickcontrols2-5.15.18/lib -Wl,-rpath-link,/nix/store/3234prc71kpdm2qlhhhgc90kb6r4si8q-qtdeclarative-5.15.18/lib -Wl,-rpath-link,/nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib -o osmscout-server-gui src/geomaster.o src/infohub.o src/logger.o src/main.o src/appsettings.o src/mapmanager.o src/modulechecker.o src/servercontroller.o src/serverdbusroot.o src/systemdservice.o src/trackdbusservice.o src/fileselector/filemodel.o src/fileselector/statfileinfo.o qrc_qml_main.o qrc_icons.o qrc_qml_kirigami.o qrc_qmake_qmake_qm_files.o moc_appsettings.o moc_geomaster.o moc_infohub.o moc_logger.o moc_mapmanager.o moc_modulechecker.o moc_servercontroller.o moc_serverdbusroot.o moc_systemdservice.o moc_trackdbusservice.o moc_filemodel.o   -L/nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib /nix/store/gviqxiqnl2514k8hwa2ap3nvbm1mh7z5-qtquickcontrols2-5.15.18/lib/libQt5QuickControls2.so /nix/store/3234prc71kpdm2qlhhhgc90kb6r4si8q-qtdeclarative-5.15.18/lib/libQt5Quick.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5Widgets.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5Gui.so /nix/store/3234prc71kpdm2qlhhhgc90kb6r4si8q-qtdeclarative-5.15.18/lib/libQt5QmlModels.so /nix/store/3234prc71kpdm2qlhhhgc90kb6r4si8q-qtdeclarative-5.15.18/lib/libQt5Qml.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5Network.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5DBus.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5Core.so -lGL -pthread
make[1]: Leaving directory &#x27;/build/source/gui&#x27;</pre>

python313Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...09a8d00&gt;, ...] == [&lt;cartopy.mpl...09a8d00&gt;, ...]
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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 77.38s (0:01:17) =</pre>

python313Packages.opensfm
<pre>&gt;       m.capture_time.value = np.random.rand(1)
        ^^^^^^^^^^^^^^^^^^^^
E       TypeError: (): incompatible function arguments. The following argument types are supported:
E           1. (arg0: opensfm.pymap.ShotMeasurementDouble, arg1: typing.SupportsFloat) -&gt; None
E
E       Invoked with: &lt;opensfm.pymap.ShotMeasurementDouble object at 0x7fff8ce31730&gt;, array([ 0.12615444])

opensfm/test/test_datastructures.py:359: TypeError
=========================== short test summary info ============================
FAILED opensfm/test/test_datastructures.py::test_camera_iterators - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_shot_measurement_setter_and_getter - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_shot_measurement_set - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_add_shot_from_shot_correct_value - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_shot_metadata_different - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_shot_metadata_assign_equal - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_add_pano_shot_from_shot_correct_value - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_many_observations_delete - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED opensfm/test/test_datastructures.py::test_clean_landmarks_with_min_observations - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED opensfm/test/test_datastructures.py::test_rec_deepcopy - TypeError: (): incompatible function arguments. The following argument type...
=========== 10 failed, 239 passed, 2 deselected in 173.20s (0:02:53) ===========</pre>

python313Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 1550.13s (0:25:50) =</pre>

python314Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...bfffee0&gt;, ...] == [&lt;cartopy.mpl...bfffee0&gt;, ...]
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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 45.01s =</pre>

python314Packages.opensfm
<pre>
        # The reconstruction has ref count = 2
        count = sys.getrefcount(rec)
&gt;       assert count == 2
E       assert 1 == 2

opensfm/test/test_types.py:264: AssertionError
=========================== short test summary info ============================
FAILED opensfm/test/test_datastructures.py::test_camera_iterators - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_shot_measurement_setter_and_getter - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_shot_measurement_set - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_add_shot_from_shot_correct_value - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_shot_metadata_different - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_shot_metadata_assign_equal - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_add_pano_shot_from_shot_correct_value - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_datastructures.py::test_many_observations_delete - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED opensfm/test/test_datastructures.py::test_clean_landmarks_with_min_observations - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED opensfm/test/test_datastructures.py::test_rec_deepcopy - TypeError: (): incompatible function arguments. The following argument type...
FAILED opensfm/test/test_types.py::test_shot_view_ref_count - assert 1 == 2
=========== 11 failed, 238 passed, 2 deselected in 190.26s (0:03:10) ===========</pre>

python314Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 1564.34s (0:26:04) =</pre>
