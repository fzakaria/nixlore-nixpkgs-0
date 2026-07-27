From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.13.1 -> 3.13.2
Date: Mon, 27 Jul 2026 20:30:18 +0000
Message-ID: <544627.c5096473964@nixpkgs.nixlore.dev>
In-Reply-To: <544627@nixpkgs.nixlore.dev>
References: <544627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544627#issuecomment-5096473964
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544627`
Commit: `f8a79cab67522860ec6287fe0b59d939e7e59e07`

---
### `x86_64-linux`

  :x: 44 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- fittrackee
- gplates
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- otb
- python313Packages.crawl4ai
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.drf-extra-fields
- python313Packages.emmiai-noether
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.mapclassify
- python313Packages.mayavi
- python313Packages.momepy
- python313Packages.netbox-documents
- python313Packages.odc-stac
- python313Packages.pandera
- python313Packages.pymedio
- python313Packages.pyotb
- python313Packages.pyradiomics
- python313Packages.shimmy
- python313Packages.vmas
- python314Packages.crawl4ai
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap5
- python314Packages.drf-extra-fields
- python314Packages.emmiai-noether
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.mapclassify
- python314Packages.mayavi
- python314Packages.momepy
- python314Packages.odc-stac
- python314Packages.pandera
- python314Packages.pymedio
- python314Packages.pyotb
- python314Packages.pyradiomics
- qgis
- qgis-ltr
- umap
- vpv
- vtk_9_6

  :white_check_mark: 163 packages built:

- ants
- appcsxcad
- bambuddy
- brlcad
- c3d
- cai
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- ezminc
- f3d
- freecad
- froide
- froide-govplan
- gdal (python314Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- grass
- haskellPackages.hgdal
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- mirtk
- mrtrix
- mysql-workbench
- ocamlPackages.gdal
- ocamlPackages_latest.gdal
- octavePackages.dicom
- octavePackages.mapping
- openems
- openorienteering-mapper
- optiland
- osmscout-server
- overturemaps
- paraview
- parmmg
- pcl
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresql17Packages.postgis
- postgresqlPackages.postgis (postgresql18Packages.postgis)
- postgresql19Packages.postgis
- pyspread
- python313Packages.alphashape
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.bsuite
- python313Packages.cartopy
- python313Packages.dicom2nifti
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fiona
- python313Packages.folium
- python313Packages.gdal
- python313Packages.gdcm
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.gstools
- python313Packages.itk
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.ngff-zarr
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.osmnx
- python313Packages.plotnine
- python313Packages.pygmt
- python313Packages.pykrige
- python313Packages.pyogrio
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.simpleitk
- python313Packages.streamlit-folium
- python313Packages.torchio
- python313Packages.vtk
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.bsuite
- python314Packages.cartopy
- python314Packages.dicom2nifti
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fiona
- python314Packages.folium
- python314Packages.gdcm
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.gstools
- python314Packages.itk
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ngff-zarr
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.osmnx
- python314Packages.plotnine
- python314Packages.pygmt
- python314Packages.pykrige
- python314Packages.pyogrio
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.simpleitk
- python314Packages.streamlit-folium
- python314Packages.torchio
- python314Packages.vtk
- python314Packages.wktutils
- pytrainer
- qcsxcad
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
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>        274 - check_tile_png256_memcached_default_1 (Not Run)
        275 - remove_tile_png256_memcached_default_1 (Not Run)
        276 - dirty_and_status_png256_memcached_default (Not Run)
        277 - stats_urls_png256_memcached_default (Not Run)
        279 - download_tile_png32_memcached_default_0 (Timeout)
        280 - check_tile_png32_memcached_default_0 (Not Run)
        281 - remove_tile_png32_memcached_default_0 (Not Run)
        282 - download_tile_png32_memcached_default_1 (Timeout)
        283 - check_tile_png32_memcached_default_1 (Not Run)
        284 - remove_tile_png32_memcached_default_1 (Not Run)
        285 - dirty_and_status_png32_memcached_default (Not Run)
        286 - stats_urls_png32_memcached_default (Not Run)
        289 - check_tile_webp_memcached_default_0 (Not Run)
        292 - check_tile_webp_memcached_default_1 (Not Run)
        294 - dirty_and_status_webp_memcached_default (Not Run)
        295 - stats_urls_webp_memcached_default (Not Run)
        298 - check_tile_add_tile_config_memcached_default_0 (Not Run)
        301 - check_tile_add_tile_config_memcached_default_1 (Not Run)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

cloudcompare
<pre>/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = double]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [-Wdeprecated-declarations]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
In file included from /nix/store/2y08f2qdxw3543fif33jknklhs1npak0-qtbase-5.15.19-dev/include/QtCore/QTextStream:1,
                 from /build/source/libs/qCC_db/include/ccGLMatrixTpl.h:28:
/nix/store/2y08f2qdxw3543fif33jknklhs1npak0-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:114: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [-Wdeprecated-declarations]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/nix/store/2y08f2qdxw3543fif33jknklhs1npak0-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
make[1]: *** [CMakeFiles/Makefile2:7762: qCC/CMakeFiles/CloudCompare.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

fittrackee
<pre>==================================== ERRORS ====================================
______ ERROR collecting fittrackee/tests/workouts/test_workouts_model.py _______
fittrackee/tests/workouts/test_workouts_model.py::TestWorkoutModelForOwner::test_it_returns_equipments: in &quot;parametrize&quot; the number of names (1):
  [&#x27;input_args&#x27;]
must be equal to the number of values (2):
  {&#x27;light&#x27;: False, &#x27;with_equipments&#x27;: True}
=========================== short test summary info ============================
ERROR fittrackee/tests/workouts/test_workouts_model.py::TestWorkoutModelForOwner - Failed: fittrackee/tests/workouts/test_workouts_model.py::TestWorkoutModelF...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
============================== 1 error in 16.27s ===============================
stopping postgresql
waiting for server to shut down...2026-07-27 08:56:48.395 UTC [1768] LOG:  received fast shutdown request
.2026-07-27 08:56:48.589 UTC [1768] LOG:  aborting any active transactions
2026-07-27 08:56:48.591 UTC [1768] LOG:  background worker &quot;logical replication launcher&quot; (PID 1779) exited with exit code 1
2026-07-27 08:56:48.592 UTC [1772] LOG:  shutting down
2026-07-27 08:56:48.615 UTC [1772] LOG:  checkpoint starting: shutdown immediate
....2026-07-27 08:56:53.227 UTC [1772] LOG:  checkpoint complete: wrote 1979 buffers (12.1%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 1 recycled; write=0.017 s, sync=4.440 s, total=4.635 s; sync files=328, longest=0.256 s, average=0.014 s; distance=14076 kB, estimate=14076 kB; lsn=0/2522F88, redo lsn=0/2522F88
2026-07-27 08:56:53.290 UTC [1768] LOG:  database system is shut down
 done
server stopped</pre>

gplates
<pre>      |                                                             |
      |                                                             CSLConstList {aka const char* const*}
/build/source/src/file-io/GdalRasterWriter.cc: In function &#x27;std::vector&lt;GPlatesPropertyValues::RasterType::Type&gt; {anonymous}::get_supported_band_types(const char*)&#x27;:
/build/source/src/file-io/GdalRasterWriter.cc:138:61: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [-fpermissive]
  138 |                 char **driver_metadata = driver-&gt;GetMetadata();
      |                                          ~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             CSLConstList {aka const char* const*}
/build/source/src/file-io/GdalRasterWriter.cc: In constructor &#x27;GPlatesFileIO::GDALRasterWriter::GDALRasterWriter(const QString&amp;, const GPlatesFileIO::RasterWriter::FormatInfo&amp;, unsigned int, unsigned int, unsigned int, GPlatesPropertyValues::RasterType::Type, bool)&#x27;:
/build/source/src/file-io/GdalRasterWriter.cc:440:65: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [-fpermissive]
  440 |         char **file_driver_metadata = d_file_driver-&gt;GetMetadata();
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                                 |
      |                                                                 CSLConstList {aka const char* const*}
[ 25%] Building CXX object src/CMakeFiles/gplates-lib.dir/file-io/GMTFormatFlowlineExport.cc.o
[ 25%] Building CXX object src/CMakeFiles/gplates-lib.dir/file-io/GMTFormatGeometryExporter.cc.o
make[2]: *** [src/CMakeFiles/gplates-lib.dir/build.make:3507: src/CMakeFiles/gplates-lib.dir/file-io/GdalRasterWriter.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:600: src/CMakeFiles/gplates-lib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

otb
<pre>-- Performing Test COMPILE_GDAL_HAS_OGR - Success
-- Performing Test GDAL_FORMATS_LIST
-- Performing Test GDAL_FORMATS_LIST - Success
-- Performing Test GDAL_HAS_JPEG
-- Performing Test GDAL_HAS_JPEG - Success
-- Performing Test GDAL_HAS_GTiff
-- Performing Test GDAL_HAS_GTiff - Success
-- Performing Test GDAL_CAN_CREATE_GTiff
Setting GDAL_CONFIG_CHECKING to ON. (all GDAL tests will run again)
CMake Error at Modules/ThirdParty/GDAL/otb-module-init.cmake:51 (message):
  Compiling Test GDAL_CAN_CREATE_GTiff - Failed

Call Stack (most recent call first):
  Modules/ThirdParty/GDAL/otb-module-init.cmake:66 (error_message)
  Modules/ThirdParty/GDAL/otb-module-init.cmake:125 (gdal_try_run)
  CMake/OTBModuleEnablement.cmake:290 (include)
  CMakeLists.txt:288 (include)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.emmiai-noether
<pre>Rewriting #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/bin/python3.13 to #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14
wrapping `/nix/store/i5k1s3px8cx5jw6hkp2jyqnvlk8lc23k-python3.13-emmiai-noether-2026.4.0/bin/noether-data&#x27;...
Rewriting #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/bin/python3.13 to #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14
wrapping `/nix/store/i5k1s3px8cx5jw6hkp2jyqnvlk8lc23k-python3.13-emmiai-noether-2026.4.0/bin/noether-train-submit-job&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: noether
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;emmiai-noether&#x27; derivation has version &#x27;2026.4.0&#x27; but .dist-info/METADATA specifies version &#x27;2.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.geoparquet
<pre>Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/0aa6shnz7x8m9dagah80n3ismrn5wjhx-python3.13-geoparquet-0.7.5
checking for references to /build/ in /nix/store/0aa6shnz7x8m9dagah80n3ismrn5wjhx-python3.13-geoparquet-0.7.5...
patching script interpreter paths in /nix/store/0aa6shnz7x8m9dagah80n3ismrn5wjhx-python3.13-geoparquet-0.7.5
stripping (with command strip and flags -S -p) in  /nix/store/0aa6shnz7x8m9dagah80n3ismrn5wjhx-python3.13-geoparquet-0.7.5/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/jj9wpi3ndga6yigdhif6qlgjq25kr1lg-python3.13-geoparquet-0.7.5-dist
checking for references to /build/ in /nix/store/jj9wpi3ndga6yigdhif6qlgjq25kr1lg-python3.13-geoparquet-0.7.5-dist...
patching script interpreter paths in /nix/store/jj9wpi3ndga6yigdhif6qlgjq25kr1lg-python3.13-geoparquet-0.7.5-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: geoparquet
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;geoparquet&#x27; derivation has version &#x27;0.7.5&#x27; but .dist-info/METADATA specifies version &#x27;0.0.3&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.mapclassify
<pre>  /build/source/mapclassify/classifiers.py:2818: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    x.shape = (x.size, 1)

mapclassify/tests/test_mapclassify.py::TestKClassifiers::test_K_classifiers
  /build/source/mapclassify/classifiers.py:3096: UserWarning: Numba not installed. Using slow pure python version.
    best = gadf(y, &quot;FisherJenks&quot;, maxk=len(y) - 1, pct=pct)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:190: UserWarning: Numba not installed. Using slow pure python version.
    x_bins = classify(x, classifier, **x_classification_kwds)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:196: UserWarning: Numba not installed. Using slow pure python version.
    y_bins = classify(y, classifier, **y_classification_kwds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
========== 1 failed, 83 passed, 2 deselected, 102 warnings in 32.34s ===========</pre>

python313Packages.odc-stac
<pre>        assert xx.B02.shape[0] == 1
        assert xx.B02.odc.geobox is not None
        assert xx.B02.odc.geobox.crs == &quot;EPSG:3857&quot;
&gt;       assert xx.time.dtype == &quot;datetime64[ns]&quot;
E       AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
E        +  where dtype(&#x27;&lt;M8[us]&#x27;) = &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857.dtype
E        +    where &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857 = &lt;xarray.Dataset&gt; Size: 10MB\nDimensions:      (y: 2282, x: 2284, time: 1)\nCoordinates:\n  * y            (y) float64 18k...B 3857\nData variables:\n    B02          (time, y, x) uint16 10MB dask.array&lt;chunksize=(1, 2282, 2284), meta=np.ndarray&gt;.time

tests/test_load.py:32: AssertionError
=============================== warnings summary ===============================
../../nix/store/4xx08s5z0p6r197v5qcyjp5427zic3mz-python3.13-xarray-2026.07.0/lib/python3.13/site-packages/xarray/core/duck_array_ops.py:277
tests/test_load.py::test_group_items
tests/test_model.py::test_solar_day
  /nix/store/4xx08s5z0p6r197v5qcyjp5427zic3mz-python3.13-xarray-2026.07.0/lib/python3.13/site-packages/xarray/core/duck_array_ops.py:277: UserWarning: no explicit representation of timezones available for np.datetime64
    return data.astype(dtype, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_load.py::test_stac_load_smoketest - AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
= 1 failed, 73 passed, 1 skipped, 9 deselected, 1 xfailed, 3 warnings in 4.73s =</pre>

python313Packages.pymedio
<pre>    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
____________________ ERROR collecting tests/test_pymedio.py ____________________
tests/test_pymedio.py:18: in &lt;module&gt;
    import pymedio.dicom as miod
pymedio/dicom.py:35: in &lt;module&gt;
    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
=========================== short test summary info ============================
ERROR pymedio/base.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/dicom.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/image.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.65s ===============================</pre>

python313Packages.pyradiomics
<pre>checking for references to /build/ in /nix/store/0qg9l1wrprl4grfaslzwbkfws6idgl0l-python3.13-pyradiomics-3.1.0-dist...
patching script interpreter paths in /nix/store/0qg9l1wrprl4grfaslzwbkfws6idgl0l-python3.13-pyradiomics-3.1.0-dist
Rewriting #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/bin/python3.13 to #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14
wrapping `/nix/store/d56y1325vrm22149v2m98a2h06is42h0-python3.13-pyradiomics-3.1.0/bin/pyradiomics&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: radiomics
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;pyradiomics&#x27; derivation has version &#x27;3.1.0&#x27; but .dist-info/METADATA specifies version &#x27;3.0.1a1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.emmiai-noether
<pre>Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/gprhkln727cjf5cbm5z9rf789cm4gl00-python3.14-emmiai-noether-2026.4.0/bin/noether-dataset-stats&#x27;...
Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/gprhkln727cjf5cbm5z9rf789cm4gl00-python3.14-emmiai-noether-2026.4.0/bin/noether-train&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: noether
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;emmiai-noether&#x27; derivation has version &#x27;2026.4.0&#x27; but .dist-info/METADATA specifies version &#x27;2.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.geoparquet
<pre>Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/bybq75ksnc9cfr4crp84khy0i8nw6d7f-python3.14-geoparquet-0.7.5
checking for references to /build/ in /nix/store/bybq75ksnc9cfr4crp84khy0i8nw6d7f-python3.14-geoparquet-0.7.5...
patching script interpreter paths in /nix/store/bybq75ksnc9cfr4crp84khy0i8nw6d7f-python3.14-geoparquet-0.7.5
stripping (with command strip and flags -S -p) in  /nix/store/bybq75ksnc9cfr4crp84khy0i8nw6d7f-python3.14-geoparquet-0.7.5/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/9npc0k4rxi68k54nhxw81jrfwzsm5afq-python3.14-geoparquet-0.7.5-dist
checking for references to /build/ in /nix/store/9npc0k4rxi68k54nhxw81jrfwzsm5afq-python3.14-geoparquet-0.7.5-dist...
patching script interpreter paths in /nix/store/9npc0k4rxi68k54nhxw81jrfwzsm5afq-python3.14-geoparquet-0.7.5-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: geoparquet
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;geoparquet&#x27; derivation has version &#x27;0.7.5&#x27; but .dist-info/METADATA specifies version &#x27;0.0.3&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.mapclassify
<pre>  /build/source/mapclassify/classifiers.py:2818: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    x.shape = (x.size, 1)

mapclassify/tests/test_mapclassify.py::TestKClassifiers::test_K_classifiers
  /build/source/mapclassify/classifiers.py:3096: UserWarning: Numba not installed. Using slow pure python version.
    best = gadf(y, &quot;FisherJenks&quot;, maxk=len(y) - 1, pct=pct)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:190: UserWarning: Numba not installed. Using slow pure python version.
    x_bins = classify(x, classifier, **x_classification_kwds)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:196: UserWarning: Numba not installed. Using slow pure python version.
    y_bins = classify(y, classifier, **y_classification_kwds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
===== 1 failed, 83 passed, 2 deselected, 102 warnings in 275.54s (0:04:35) =====</pre>

python314Packages.odc-stac
<pre>        assert xx.B02.shape[0] == 1
        assert xx.B02.odc.geobox is not None
        assert xx.B02.odc.geobox.crs == &quot;EPSG:3857&quot;
&gt;       assert xx.time.dtype == &quot;datetime64[ns]&quot;
E       AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
E        +  where dtype(&#x27;&lt;M8[us]&#x27;) = &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857.dtype
E        +    where &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857 = &lt;xarray.Dataset&gt; Size: 10MB\nDimensions:      (y: 2282, x: 2284, time: 1)\nCoordinates:\n  * y            (y) float64 18k...B 3857\nData variables:\n    B02          (time, y, x) uint16 10MB dask.array&lt;chunksize=(1, 2282, 2284), meta=np.ndarray&gt;.time

tests/test_load.py:32: AssertionError
=============================== warnings summary ===============================
../../nix/store/dswahbd33acawxd74jl28lq1znals2xx-python3.14-xarray-2026.07.0/lib/python3.14/site-packages/xarray/core/duck_array_ops.py:277
tests/test_load.py::test_group_items
tests/test_model.py::test_solar_day
  /nix/store/dswahbd33acawxd74jl28lq1znals2xx-python3.14-xarray-2026.07.0/lib/python3.14/site-packages/xarray/core/duck_array_ops.py:277: UserWarning: no explicit representation of timezones available for np.datetime64
    return data.astype(dtype, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_load.py::test_stac_load_smoketest - AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
= 1 failed, 73 passed, 1 skipped, 9 deselected, 1 xfailed, 3 warnings in 2.36s =</pre>

python314Packages.pymedio
<pre>    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
____________________ ERROR collecting tests/test_pymedio.py ____________________
tests/test_pymedio.py:18: in &lt;module&gt;
    import pymedio.dicom as miod
pymedio/dicom.py:35: in &lt;module&gt;
    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
=========================== short test summary info ============================
ERROR pymedio/base.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/dicom.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/image.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.86s ===============================</pre>

python314Packages.pyradiomics
<pre>checking for references to /build/ in /nix/store/mjllcsa1v9fypcg180v6larrprki4b0n-python3.14-pyradiomics-3.1.0-dist...
patching script interpreter paths in /nix/store/mjllcsa1v9fypcg180v6larrprki4b0n-python3.14-pyradiomics-3.1.0-dist
Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/x1217vkqp6xhr3zad25vg53qn3r97a1x-python3.14-pyradiomics-3.1.0/bin/pyradiomics&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: radiomics
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;pyradiomics&#x27; derivation has version &#x27;3.1.0&#x27; but .dist-info/METADATA specifies version &#x27;3.0.1a1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

vpv
<pre>[ 81%] Building CXX object CMakeFiles/libvpv.dir/src/editors.cpp.o
[ 81%] Building CXX object CMakeFiles/libvpv.dir/src/events.cpp.o
[ 82%] Building CXX object CMakeFiles/libvpv.dir/src/imgui_custom.cpp.o
[ 83%] Building CXX object CMakeFiles/libvpv.dir/src/ImageCache.cpp.o
[ 84%] Building CXX object CMakeFiles/libvpv.dir/src/ImageCollection.cpp.o
[ 85%] Building CXX object CMakeFiles/libvpv.dir/src/ImageProvider.cpp.o
[ 85%] Building CXX object CMakeFiles/libvpv.dir/src/LoadingThread.cpp.o
[ 86%] Building CXX object CMakeFiles/libvpv.dir/src/Terminal.cpp.o
[ 87%] Building CXX object CMakeFiles/libvpv.dir/src/EditGUI.cpp.o
/build/source/src/ImageCollection.cpp: In function &#x27;std::vector&lt;std::filesystem::__cxx11::path&gt; unpack_gdal_subdatasets(const std::string&amp;)&#x27;:
/build/source/src/ImageCollection.cpp:376:40: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [-fpermissive]
  376 |     char** subdatasets = g-&gt;GetMetadata(&quot;SUBDATASETS&quot;);
      |                          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
      |                                        |
      |                                        CSLConstList {aka const char* const*}
[ 88%] Building CXX object CMakeFiles/libvpv.dir/src/icons.cpp.o
make[2]: *** [CMakeFiles/libvpv.dir/build.make:359: CMakeFiles/libvpv.dir/src/ImageCollection.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1239: CMakeFiles/libvpv.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
  hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
  usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
  sdrGlslfx

Call Stack (most recent call first):
  /nix/store/0l0hnlqs6l5wlfdk5q13iv3fk3acdnyq-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
