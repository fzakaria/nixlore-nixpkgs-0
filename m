From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gdal: 3.11.4 -> 3.12.0
Date: Thu, 20 Nov 2025 05:16:19 +0000
Message-ID: <462971.c3555856650@nixpkgs.nixlore.dev>
In-Reply-To: <462971@nixpkgs.nixlore.dev>
References: <462971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462971#issuecomment-3555856650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462971`
Commit: `7d8acc3a9f4bd1dfc62801dcb652a9240be5405a`

---
### `x86_64-linux`

  :x: 62 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- elmerfem
- merkaartor
- openems
- otb
- paraview
- parmmg
- parmmg.dev
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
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
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- qcsxcad
- qcsxcad.dev
- rtabmap
- sumo
- umap
- umap.dist
- vtk-full
- vtkWithQt6

  :white_check_mark: 249 packages built:

- ants
- c3d
- cloudcompare
- csxcad
- elastix
- entwine
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gdal (python313Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- itk (itk_5)
- itk_5_2
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- mirtk
- mrtrix
- mysql-workbench
- octavePackages.dicom
- octavePackages.mapping
- openorienteering-mapper
- osmscout-server
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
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
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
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
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.itk
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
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
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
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
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- simpleitk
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

apacheHttpdPackages.mod_tile
<pre>      Start 19: status_and_dirty_webp
21/25 Test #19: status_and_dirty_webp ............   Passed    2.24 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.04 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.12 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.06 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.07 sec

92% tests passed, 2 tests failed out of 25

Total Test time (real) = 173.03 sec

The following tests FAILED:
	  6 - render_expired (Timeout)
	  8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

merkaartor
<pre>      |                                    |
      |                                    const OGRSpatialReference*
/build/source/src/ImportExport/ImportExportGdal.cpp:393:71: error: invalid conversion from &#x27;const OGRFieldDefn*&#x27; to &#x27;OGRFieldDefn*&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  393 |                         OGRFieldDefn  *fd = poFeature-&gt;GetFieldDefnRef(i);
      |                                             ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~
      |                                                                       |
      |                                                                       const OGRFieldDefn*
[ 62%] Building CXX object CMakeFiles/merkaartor.dir/src/Layers/OsmRenderLayer.cpp.o
[ 63%] Building CXX object CMakeFiles/merkaartor.dir/src/Layers/LayerWidget.cpp.o
/build/source/src/ImportExport/ImportExportGdal.cpp: In member function &#x27;virtual bool ImportExportGdal::export_(const QList&lt;Feature*&gt;&amp;)&#x27;:
/build/source/src/ImportExport/ImportExportGdal.cpp:158:25: warning: ignoring return value of function declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  158 |     poLayer-&gt;CreateField( &amp;oField );
      |     ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
/build/source/src/ImportExport/ImportExportGdal.cpp:160:25: warning: ignoring return value of function declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  160 |     poLayer-&gt;CreateField( &amp;oField );
      |     ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
make[2]: *** [CMakeFiles/merkaartor.dir/build.make:1328: CMakeFiles/merkaartor.dir/src/ImportExport/ImportExportGdal.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:148: CMakeFiles/merkaartor.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

otb
<pre>[ 21%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_ffu__com.c.o
[ 21%] Linking CXX shared library ../../../../../lib/libOTBCurlAdapters.so
[ 21%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_test__com.c.o
[ 21%] Built target OTBCurlAdapters
[ 21%] Linking CXX executable ../../../bin/OTBConvolutionHeaderTest1
[ 21%] Linking CXX shared library ../../../../../lib/libOTBPolarimetry.so
[ 21%] Built target OTBCommonHeaderTest2
[ 22%] Linking CXX shared library ../../../../../lib/libOTBFuzzy.so
[ 22%] Built target OTBColorMapHeaderTest1
[ 22%] Built target OTBMetricsHeaderTest1
[ 22%] Built target OTBPolarimetry
[ 22%] Built target OTBFuzzy
[ 22%] Linking CXX shared library ../../../../../lib/libOTBWavelet.so
[ 22%] Built target OTBConvolutionHeaderTest1
[ 22%] Linking C shared library ../../../../lib/libotb6S.so
[ 22%] Built target otb6S
[ 22%] Linking CXX executable ../../../../bin/OTBTexturesHeaderTest1
[ 22%] Built target OTBWavelet
[ 22%] Built target OTBTexturesHeaderTest1
make: *** [Makefile:166: all] Error 2</pre>

python312Packages.opencv4Full
<pre>[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_gstreamersource_tests.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_streaming_queue_source_tests.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_streaming_sync_tests.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_streaming_tests.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_streaming_utils_test.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_streaming_vpl_core_test.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_streaming_vpl_data_provider.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_streaming_vpl_device_selector.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/streaming/gapi_streaming_vpp_preproc_test.cpp.o
[ 98%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/test_main.cpp.o
[100%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/util/any_tests.cpp.o
[100%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/util/optional_tests.cpp.o
[100%] Building CXX object modules/gapi/CMakeFiles/opencv_test_gapi.dir/test/util/variant_tests.cpp.o
[100%] Linking CXX executable ../../bin/opencv_test_gapi
[100%] Built target opencv_test_gapi
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [modules/python3/CMakeFiles/opencv_python3.dir/build.make:79: modules/python3/CMakeFiles/opencv_python3.dir/__/src2/cv2.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:9339: modules/python3/CMakeFiles/opencv_python3.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

python312Packages.rasterio
<pre>    warnings.warn(

tests/test_show_versions.py::test_get_deps_info
tests/test_show_versions.py::test_show_versions_with_gdal
tests/test_rio_main.py::test_show_versions
  /nix/store/ch5dpngkxp3y72m8j8j0rjl1l9rimpyk-python3.12-rasterio-1.4.3/lib/python3.12/site-packages/rasterio/_show_versions.py:74: DeprecationWarning: The &#x27;__version__&#x27; attribute is deprecated and will be removed in Click 9.1. Use feature detection or &#x27;importlib.metadata.version(&quot;click&quot;)&#x27; instead.
    return module.__version__

tests/test_dtypes.py::test_cant_cast_dtype_nan[uint8]
tests/test_dtypes.py::test_cant_cast_dtype_nan[uint16]
tests/test_dtypes.py::test_cant_cast_dtype_nan[uint32]
tests/test_dtypes.py::test_cant_cast_dtype_nan[int32]
  /nix/store/ch5dpngkxp3y72m8j8j0rjl1l9rimpyk-python3.12-rasterio-1.4.3/lib/python3.12/site-packages/rasterio/dtypes.py:208: RuntimeWarning: invalid value encountered in cast
    return numpy.allclose(values, values.astype(dtype), equal_nan=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_blocks.py::test_odd_blocksize_error[blocksizes0] - rasterio.errors.RasterioIOError: test.tif: BLOCKXSIZE must be a multiple of 16
FAILED tests/test_blocks.py::test_odd_blocksize_error[blocksizes1] - rasterio.errors.RasterioIOError: test.tif: BLOCKYSIZE must be a multiple of 16
= 2 failed, 1507 passed, 4 skipped, 377 deselected, 7 xfailed, 5 xpassed, 48 warnings in 199.48s (0:03:19) =</pre>

python313Packages.rasterio
<pre>
tests/test_rio_blocks.py::test_windows_indent
tests/test_rio_blocks.py::test_windows_compact
tests/test_rio_blocks.py::test_windows_projected
tests/test_rio_blocks.py::test_windows_exception
tests/test_rio_blocks.py::test_windows_sequence
tests/test_rio_blocks.py::test_windows_precision
tests/test_rio_blocks.py::test_windows
  /nix/store/sn3apy0f0lmb60iilw0yizrq47yqd332-python3.13-cligj-0.7.2/lib/python3.13/site-packages/cligj/__init__.py:111: FutureWarning: Sequences of Features, not FeatureCollections, will be the default in version 1.0.0
    callback=lambda ctx, param, value: warn(

tests/test_rio_info.py::test_info_stats_only
  /nix/store/fm9q8myzm68gc2clfa7hjxx2daznjmla-python3.13-rasterio-1.4.3/lib/python3.13/site-packages/rasterio/rio/info.py:118: RasterioDeprecationWarning: statistics() will be removed in 2.0.0. Please switch to stats().
    st = src.statistics(bidx)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_blocks.py::test_odd_blocksize_error[blocksizes1] - rasterio.errors.RasterioIOError: test.tif: BLOCKYSIZE must be a multiple of 16
FAILED tests/test_blocks.py::test_odd_blocksize_error[blocksizes0] - rasterio.errors.RasterioIOError: test.tif: BLOCKXSIZE must be a multiple of 16
= 2 failed, 1507 passed, 4 skipped, 377 deselected, 7 xfailed, 5 xpassed, 48 warnings in 201.41s (0:03:21) =</pre>

sumo
<pre>[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Stauzaehlerdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Stopschilddefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Streckendefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Streckentypdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_TEAPACDefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_VWunschentscheidungsdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Verbindungsdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Verkehrszusammensetzungsdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Verlustzeitmessungsdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Zeitenverteilungsdefinition.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Zeitschrittfaktor.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Zuflussdefinition.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Zusammensetzungsdefinition.cpp.o
[ 54%] Linking CXX static library libguisim.a
[ 54%] Built target guisim
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser__XKurvedefinition.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser__XVerteilungsdefinition.cpp.o
[ 54%] Linking CXX static library libnetimport_vissim_typeloader.a
[ 54%] Built target netimport_vissim_typeloader
make: *** [Makefile:146: all] Error 2</pre>

vtk-full
<pre>[  9%] Built target vtkIOExportPDF-hierarchy
[  9%] Generating the wrap hierarchy for VTK::IOExportGL2PS
[  9%] Built target vtkIOExportGL2PS-hierarchy
[  9%] Generating the wrap hierarchy for VTK::IOAlembic
[  9%] Built target vtkIOAlembic-hierarchy
[  9%] Generating the wrap hierarchy for VTK::GeovisGDAL
[  9%] Built target vtkGeovisGDAL-hierarchy
[  9%] Generating the wrap hierarchy for VTK::DomainsParallelChemistry
[  9%] Built target vtkDomainsParallelChemistry-hierarchy
[  9%] Generating the wrap hierarchy for VTK::DomainsChemistryOpenGL2
[  9%] Built target vtkDomainsChemistryOpenGL2-hierarchy
[  9%] Generating the wrap hierarchy for VTK::WebGLExporter
[  9%] Built target vtkWebGLExporter-hierarchy
[  9%] Generating the wrap hierarchy for VTK::IOMPIParallel
[  9%] Built target vtkIOMPIParallel-hierarchy
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Common/Core/CMakeFiles/CommonCore.dir/build.make:2935: Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointArrayInstantiate_int.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:18625: Common/Core/CMakeFiles/CommonCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

vtkWithQt6
<pre>[ 17%] Generating the wrap hierarchy for VTK::DomainsMicroscopy
[ 17%] Built target vtkDomainsMicroscopy-hierarchy
[ 17%] Generating the wrap hierarchy for VTK::DomainsChemistry
[ 17%] Built target vtkDomainsChemistry-hierarchy
[ 17%] Generating the wrap hierarchy for VTK::IOGeometry
[ 17%] Built target vtkIOGeometry-hierarchy
[ 17%] Generating the wrap hierarchy for VTK::WebGLExporter
[ 17%] Built target vtkWebGLExporter-hierarchy
[ 17%] Generating the wrap hierarchy for VTK::IOParallel
[ 17%] Built target vtkIOParallel-hierarchy
[ 17%] Generating the wrap hierarchy for VTK::IOExportGL2PS
[ 17%] Built target vtkIOExportGL2PS-hierarchy
[ 17%] Generating the wrap hierarchy for VTK::GeovisGDAL
[ 17%] Built target vtkGeovisGDAL-hierarchy
[ 17%] Generating the wrap hierarchy for VTK::DomainsChemistryOpenGL2
[ 17%] Built target vtkDomainsChemistryOpenGL2-hierarchy
[ 17%] Linking CXX shared library ../../../lib/libvtkioss.so
[ 17%] Built target ioss
make[1]: *** [CMakeFiles/Makefile2:6900: Common/Core/CMakeFiles/CommonCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
