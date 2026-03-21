From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.2 -> 3.12.3
Date: Sat, 21 Mar 2026 19:14:10 +0000
Message-ID: <501680.c4104027621@nixpkgs.nixlore.dev>
In-Reply-To: <501680@nixpkgs.nixlore.dev>
References: <501680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501680#issuecomment-4104027621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501680`
Commit: `ecbbcdd64e0ff468ef6ab85c52da4bacbb2d0828`

---
### `x86_64-linux`

  :x: 40 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- openems
- osmscout-server
- otb
- pcl
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- valhalla

  :white_check_mark: 266 packages built:

- ants
- appcsxcad
- c3d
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
- openorienteering-mapper
- paraview
- parmmg
- parmmg.dev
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
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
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
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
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
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.osmnx
- python314Packages.osmnx.dist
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
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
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
- supercell-wx
- survex
- therion
- tunnelx
- udig
- umap
- umap.dist
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>         34 - render_expired_tcp_file (Timeout)
         35 - render_expired_config_tcp_file (Timeout)
         38 - render_list_tcp_file (Timeout)
         39 - render_list_config_tcp_file (Timeout)
         40 - render_list_stdin_tcp_file (Timeout)
         41 - render_list_stdin_config_tcp_file (Timeout)
         42 - render_old_tcp_file (Timeout)
         43 - render_old_config_tcp_file (Timeout)
         44 - render_old_config_timestamp_tcp_file (Timeout)
        125 - render_expired_sock_memcached_custom (Timeout)
        126 - render_expired_config_sock_memcached_custom (Timeout)
        129 - render_list_sock_memcached_custom (Timeout)
        130 - render_list_config_sock_memcached_custom (Timeout)
        131 - render_list_stdin_sock_memcached_custom (Timeout)
        132 - render_list_stdin_config_sock_memcached_custom (Timeout)
        133 - render_old_sock_memcached_custom (Timeout)
        134 - render_old_config_sock_memcached_custom (Timeout)
        135 - render_old_config_timestamp_sock_memcached_custom (Timeout)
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

pcl
<pre>[ 60%] Building CXX object features/CMakeFiles/pcl_features.dir/src/boundary.cpp.o
[ 60%] Linking CXX shared library ../lib/libpcl_tracking.so
[ 60%] Built target pcl_tracking
[ 60%] Building CXX object features/CMakeFiles/pcl_features.dir/src/cppf.cpp.o
[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/cvfh.cpp.o
[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/our_cvfh.cpp.o
[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/crh.cpp.o
[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/don.cpp.o
[ 61%] Building CXX object features/CMakeFiles/pcl_features.dir/src/fpfh.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/from_meshes.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/gasd.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/gfpfh.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/intensity_gradient.cpp.o
[ 62%] Building CXX object features/CMakeFiles/pcl_features.dir/src/intensity_spin.cpp.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [features/CMakeFiles/pcl_features.dir/build.make:121: features/CMakeFiles/pcl_features.dir/src/multiscale_feature_persistence.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1476: features/CMakeFiles/pcl_features.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python313Packages.momepy
<pre>platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/build/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 5.77s ===============================</pre>

python313Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name resolution&gt;

/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/urllib/request.py:1322: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
================= 130 passed, 2 deselected, 2 errors in 7.82s ==================</pre>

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
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 567.51s (0:09:27) =</pre>

python313Packages.rioxarray
<pre>/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b01_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;20b593a4-b53a-4ab5-aba3-7f2ceeb948fd&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b02_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;955011bc-f348-4a2a-aee6-e2a5b21860f4&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b03_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;a217788e-3cb5-44cb-9257-2aac4ad9a6eb&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:num_observations_500m&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;4e6e1f56-db05-4494-a47a-d3acfee96bfc&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;066c105f-beba-4fe3-8968-b3a465fb7c78&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:granule_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;a13e9fa8-2201-46b8-8508-21fca5f0303f&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:state_1km_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;026998eb-9bbf-4ff4-9011-7b408089c85a&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;915bfd74-0011-479f-a777-368dc7696b81&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;10a3e9b7-cb10-4dbc-9976-c0c2e11527c7&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:num_observations_1km&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;c0ce083a-f857-4b2e-957b-a818a177efdc&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()</pre>

python314Packages.momepy
<pre>platform linux -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/build/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 4.22s ===============================</pre>

python314Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name resolution&gt;

/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/urllib/request.py:1324: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
================= 130 passed, 2 deselected, 2 errors in 3.61s ==================</pre>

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
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 1065.40s (0:17:45) =</pre>

python314Packages.rioxarray
<pre>/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:num_observations_1km&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;38a59e3c-06b9-4158-ab45-af566399f9f0&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:granule_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;684d5765-91e3-4027-ac92-532a0c595def&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:state_1km_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;fd510188-03ba-4e3d-8c0f-0f9bb2e5cf6b&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;07a46c24-1914-47e7-a9d3-ee9afff4402e&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;3994a04e-ee18-46c0-82f7-4dded8801903&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;1b38f17d-7159-4220-a676-820a931db700&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;79938d3a-9f39-4142-a3f8-18275dae229f&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;260207e4-64e1-4d07-af2d-5679553f2bb3&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:gflags_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;79757716-9c8f-412a-b16b-1a253a2863a4&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db61e80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:orbit_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;83c82e58-62a0-4af0-b144-ab4a6a6954ba&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()</pre>

valhalla
<pre>make[1]: *** [CMakeFiles/Makefile2:1836: src/mjolnir/CMakeFiles/valhalla-mjolnir.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 47%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/polygon_search.cc.o
[ 48%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/isochrone_action.cc.o
[ 48%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/locate_action.cc.o
[ 48%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/node_search.cc.o
[ 49%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/route_action.cc.o
[ 49%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/geometry_helpers.cc.o
[ 50%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/map_matcher_factory.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/search.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/trace_route_action.cc.o
[ 50%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/config.cc.o
[ 50%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/candidate_search.cc.o
[ 51%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/map_matcher.cc.o
[ 51%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/match_route.cc.o
[ 51%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/transition_cost_model.cc.o
[ 52%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/viterbi_search.cc.o
[ 52%] Built target valhalla-loki
[ 52%] Built target valhalla-meili
make: *** [Makefile:156: all] Error 2</pre>
