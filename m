From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.1 -> 3.12.2
Date: Tue, 10 Feb 2026 06:30:22 +0000
Message-ID: <488833.c3875614457@nixpkgs.nixlore.dev>
In-Reply-To: <488833@nixpkgs.nixlore.dev>
References: <488833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488833#issuecomment-3875614457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488833`
Commit: `4c542cc66931138342ee4b9dc4889cdace7fcacb`

---
### `x86_64-linux`

  :x: 40 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- freecad
- paraview
- parmmg
- parmmg.dev
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.vtk
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- supercell-wx
- vtk-full

  :white_check_mark: 260 packages built:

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
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- gplates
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
- octavePackages.dicom
- octavePackages.mapping
- openems
- openorienteering-mapper
- osmscout-server
- otb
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
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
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
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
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
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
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
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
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
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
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
- qgis.man
- qmapshack
- rtabmap
- saga
- simpleitk
- sumo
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
- vtkWithQt6

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>        219 - render_expired_sock_memcached_default (Timeout)
        220 - render_expired_config_sock_memcached_default (Timeout)
        223 - render_list_sock_memcached_default (Timeout)
        224 - render_list_config_sock_memcached_default (Timeout)
        225 - render_list_stdin_sock_memcached_default (Timeout)
        226 - render_list_stdin_config_sock_memcached_default (Timeout)
        227 - render_old_sock_memcached_default (Timeout)
        228 - render_old_config_sock_memcached_default (Timeout)
        229 - render_old_config_timestamp_sock_memcached_default (Timeout)
        240 - render_expired_tcp_memcached_default (Timeout)
        241 - render_expired_config_tcp_memcached_default (Timeout)
        244 - render_list_tcp_memcached_default (Timeout)
        245 - render_list_config_tcp_memcached_default (Timeout)
        246 - render_list_stdin_tcp_memcached_default (Timeout)
        247 - render_list_stdin_config_tcp_memcached_default (Timeout)
        248 - render_old_tcp_memcached_default (Timeout)
        249 - render_old_config_tcp_memcached_default (Timeout)
        250 - render_old_config_timestamp_tcp_memcached_default (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

python313Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff886cf830&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff886cf830&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 145.88s (0:02:25) =</pre>

python313Packages.vtk
<pre>[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkPointPickerSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkRenderedAreaPickerSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkScenePickerSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkInteractorStyleSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkInteractorStyle3DSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkInteractorStyleSwitchBaseSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTDxInteractorStyleSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTDxInteractorStyleCameraSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTDxInteractorStyleSettingsSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkStringToImageSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTextMapperSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTextPropertySerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTextPropertyCollectionSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTextRendererSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkAbstractInteractionDeviceSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkAbstractRenderDeviceSerDes.cxx.o
[ 65%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkRenderWidgetSerDes.cxx.o
[ 65%] Linking CXX shared library ../../lib/libvtkRenderingCore.so
[ 65%] Built target RenderingCore
make: *** [Makefile:136: all] Error 2</pre>

python314Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff745cd310&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff745cd310&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 103.20s (0:01:43) =</pre>

supercell-wx
<pre>[601/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/color_table_layer.cpp.o
[602/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/manager/timeline_manager.cpp.o
[603/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/generic_layer.cpp.o
[604/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/layer_wrapper.cpp.o
[605/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/map_context.cpp.o
[606/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/map_provider.cpp.o
[607/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/overlay_product_layer.cpp.o
[608/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/manager/text_event_manager.cpp.o
FAILED: [code=1] scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/manager/text_event_manager.cpp.o
/nix/store/ybnikrlrpgx60hh81h3350r1kcvacvj4-gcc-wrapper-14.3.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CONTAINER_DYN_LINK -DBOOST_CONTAINER_NO_LIB -DBOOST_IOSTREAMS_DYN_LINK -DBOOST_IOSTREAMS_NO_LIB -DBOOST_JSON_DYN_LINK -DBOOST_JSON_NO_LIB -DBOOST_RANDOM_DYN_LINK -DBOOST_RANDOM_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DBOOST_TIMER_DYN_LINK -DBOOST_TIMER_NO_LIB -DFMT_SHARED -DHAVE_FENV -DIMGUI_USER_CONFIG=&quot;&lt;scwx/external/imgui/imconfig.h&gt;&quot; -DNDEBUG -DQT_CORE_LIB -DQT_GUI_LIB -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_NO_EMIT -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_POSITIONING_LIB -DQT_SERIALPORT_LIB -DQT_SQL_LIB -DQT_SVG_LIB -DQT_WAYLANDCLIENT_LIB -DQT_WIDGETS_LIB -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DSPDLOG_SHARED_LIB -DUSE_UNSTABLE_GEOS_CPP_API -I/build/source/build/scwx-qt -I/build/source/scwx-qt -I/build/source/build/scwx-qt/scwx-qt_autogen/include -I/build/source/scwx-qt/source -I/build/source/external/imgui -I/build/source/external/imgui-backend-qt -I/build/source/external/maplibre-native/include -I/build/source/external/maplibre-native-qt/src/core/include -I/build/source/build/external/maplibre-native-qt/src/core/include -I/nix/store/cp127kvyd9hz7234jljxg5jfrcn36qpx-stb-0-unstable-2023-01-29/include/stb -I/build/source/external/textflowcpp -I/build/source/external/maplibre-native-qt/src/core -I/build/source/build/external/gladsources/glad_gl_core_33/include -I/build/source/external/include -I/build/source/external/qt6ct/src -I/build/source/wxdata/include -I/build/source/external/units/include -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtWaylandClient -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/mkspecs/linux-g++ -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtGui -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtWidgets -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtOpenGLWidgets -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtOpenGL -isystem /nix/store/7xk68ynm8kcrgvi0lrj047cwmm8hdiqv-qtmultimedia-6.10.1/include/QtMultimedia -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtNetwork -isystem /nix/store/0q89ikynbbh99xy65yyls0mpc5fsqwl7-qtpositioning-6.10.1/include/QtPositioning -isystem /nix/store/w4w7nzslla68j7k9mk1dk6dnyyp3wigi-qtserialport-6.10.1/include/QtSerialPort -isystem /nix/store/apkm90xsp57mhklwhj5vlysibpj3djw0-qtsvg-6.10.1/include/QtSvg -isystem /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtSql -isystem /nix/store/b57da0zbm8hi05jilkggpcw4s6fdnnag-geos-3.14.1/include/geos -isystem /nix/store/yl9p47yg3qzw1xf9b3pnfav0mgy1qik9-libxml2-2.15.1-dev/include/libxml2 -Wno-error=deprecated-declarations -Wno-error=maybe-uninitialized -Wno-error=restrict -Wno-error=stringop-overflow -DQT_NO_USE_NODISCARD_FILE_OPEN -DBOOST_ALL_NO_LIB -O3 -DNDEBUG -std=gnu++20 -Wall -Wextra -Wpedantic -Werror -g -fPIC -ffp-contract=off -MD -MT scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/manager/text_event_manager.cpp.o -MF scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/manager/text_event_manager.cpp.o.d -o scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/manager/text_event_manager.cpp.o -c /build/source/scwx-qt/source/scwx/qt/manager/text_event_manager.cpp
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
[609/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/marker_layer.cpp.o
[610/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/overlay_layer.cpp.o
[611/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/placefile_layer.cpp.o
[612/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/alert_layer.cpp.o
[613/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/manager/radar_product_manager.cpp.o
[614/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/radar_product_layer.cpp.o
[615/777] Building CXX object scwx-qt/CMakeFiles/scwx-qt.dir/source/scwx/qt/map/map_widget.cpp.o
ninja: build stopped: subcommand failed.</pre>

vtk-full
<pre>[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkScenePickerSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkInteractorStyleSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkInteractorStyle3DSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkInteractorStyleSwitchBaseSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTDxInteractorStyleSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTDxInteractorStyleCameraSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTDxInteractorStyleSettingsSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkStringToImageSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTextMapperSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTextPropertySerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTextPropertyCollectionSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkTextRendererSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkAbstractInteractionDeviceSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkAbstractRenderDeviceSerDes.cxx.o
[ 61%] Building CXX object Rendering/Core/CMakeFiles/RenderingCore.dir/vtkRenderWidgetSerDes.cxx.o
[ 61%] Linking CXX shared library ../../lib/libvtkFiltersFlowPaths.so
[ 61%] Built target FiltersFlowPaths
[ 62%] Linking CXX shared library ../../lib/libvtkRenderingCore.so
[ 62%] Built target RenderingCore
make: *** [Makefile:136: all] Error 2</pre>
