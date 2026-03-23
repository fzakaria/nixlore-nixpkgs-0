From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.7.1 -> 9.8.0
Date: Mon, 23 Mar 2026 04:57:35 +0000
Message-ID: <498606.c4108003388@nixpkgs.nixlore.dev>
In-Reply-To: <498606@nixpkgs.nixlore.dev>
References: <498606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498606#issuecomment-4108003388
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

  :x: 77 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- gplates
- openems
- osmscout-server
- otb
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
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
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
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.labelbox
- python314Packages.labelbox.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.opensfm
- python314Packages.opensfm.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.vtk
- umap
- umap.dist
- valhalla
- vtk-full

  :white_check_mark: 269 packages built:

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
- python314Packages.fiona
- python314Packages.fiona.dist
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
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.itk
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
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
- python314Packages.py3dtiles
- python314Packages.py3dtiles.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyproj
- python314Packages.pyproj.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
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
- spatialite-gui
- spatialite-tools
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtkWithQt6
- vtk_9_6
- xastir
- xygrib

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>        287 - tile_expired_png32_memcached_default (Not Run)
        288 - download_tile_webp_memcached_default_0 (Not Run)
        289 - check_tile_webp_memcached_default_0 (Not Run)
        290 - remove_tile_webp_memcached_default_0 (Not Run)
        291 - download_tile_webp_memcached_default_1 (Not Run)
        292 - check_tile_webp_memcached_default_1 (Not Run)
        293 - remove_tile_webp_memcached_default_1 (Not Run)
        294 - dirty_and_status_webp_memcached_default (Not Run)
        295 - stats_urls_webp_memcached_default (Not Run)
        296 - tile_expired_webp_memcached_default (Not Run)
        297 - download_tile_add_tile_config_memcached_default_0 (Not Run)
        298 - check_tile_add_tile_config_memcached_default_0 (Not Run)
        299 - remove_tile_add_tile_config_memcached_default_0 (Not Run)
        300 - download_tile_add_tile_config_memcached_default_1 (Not Run)
        301 - check_tile_add_tile_config_memcached_default_1 (Not Run)
        302 - remove_tile_add_tile_config_memcached_default_1 (Not Run)
        303 - renderd_num_threads_memcached_default (Not Run)
        306 - tilejson_url_memcached_default (Not Run)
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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 80.20s (0:01:20) =</pre>

python313Packages.labelbox
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built labelbox-7.3.0-py3-none-any.whl
Finished creating a wheel...
/build/source/libs/labelbox/dist /build/source/libs/labelbox
Unpacking to: unpacked/labelbox-7.3.0...OK
Repacking wheel as ./labelbox-7.3.0-py3-none-any.whl...OK
/build/source/libs/labelbox
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for labelbox-7.3.0-py3-none-any.whl
  - pyyaml not installed</pre>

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
=============================== 1 error in 3.04s ===============================</pre>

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
================= 130 passed, 2 deselected, 2 errors in 15.22s =================</pre>

python313Packages.opensfm
<pre>&gt;       m.capture_time.value = np.random.rand(1)
        ^^^^^^^^^^^^^^^^^^^^
E       TypeError: (): incompatible function arguments. The following argument types are supported:
E           1. (arg0: opensfm.pymap.ShotMeasurementDouble, arg1: typing.SupportsFloat) -&gt; None
E
E       Invoked with: &lt;opensfm.pymap.ShotMeasurementDouble object at 0x7fff8d475430&gt;, array([ 0.12615444])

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
=========== 10 failed, 239 passed, 2 deselected in 142.17s (0:02:22) ===========</pre>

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
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 818.04s (0:13:38) =</pre>

python313Packages.rioxarray
<pre>/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b01_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;59803229-730f-48a8-a376-7eafff4a62fc&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b02_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;45bfa0c1-389a-4e87-b26e-5b9293f5ca93&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b03_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;097139e7-7e6f-413f-92a3-c09b54039b18&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:num_observations_500m&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;7acc2cdc-6209-4f95-a052-06ff22f592e4&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;c7a5509f-62b5-4092-a9b6-b8f95d27af8c&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:granule_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;378d3572-3e3e-433b-9b2e-3105c4388d13&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:state_1km_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;fd107bdd-9624-4990-9296-2e6d89c0d91d&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;ef2238c9-1156-40eb-9b26-82c21964ca13&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;c43696de-bad2-44dc-842e-9106d213dedc&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:num_observations_1km&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;7cdb73d4-dbf6-4306-a01a-45510f996e38&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()</pre>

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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 69.48s (0:01:09) =</pre>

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
============================== 1 error in 12.43s ===============================</pre>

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
================= 130 passed, 2 deselected, 2 errors in 17.06s =================</pre>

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
=========== 11 failed, 238 passed, 2 deselected in 144.29s (0:02:24) ===========</pre>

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
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 1473.55s (0:24:33) =</pre>

python314Packages.rioxarray
<pre>  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;d1641df3-6f31-4f3c-95ea-49408c73689c&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;b3dac32b-6f05-4c0a-a1f0-fc3ef4c29e9b&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;a2bfa32f-438a-4cf6-af39-9d0ab38e9e0b&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:gflags_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;d3ee74b1-f84a-4c4b-b06b-a69a053d29f7&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:orbit_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;6f15f8a9-b4cd-4579-90a4-a888a145d347&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
Error in sys.excepthook:

Original exception was:
Error in sys.excepthook:

Original exception was:
Error in sys.excepthook:

Original exception was:</pre>

python314Packages.vtk
<pre>[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 41%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Filters/Core/CMakeFiles/FiltersCore.dir/build.make:429: Filters/Core/CMakeFiles/FiltersCore.dir/vtkContour3DLinearGrid.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:17934: Filters/Core/CMakeFiles/FiltersCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

valhalla
<pre>[ 47%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/map_matcher.cc.o
[ 47%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/match_route.cc.o
make[1]: *** [CMakeFiles/Makefile2:1836: src/mjolnir/CMakeFiles/valhalla-mjolnir.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 47%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/transition_cost_model.cc.o
[ 48%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/viterbi_search.cc.o
[ 49%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/reach.cc.o
[ 49%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/matrix_action.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/status_action.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/transit_available_action.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/polygon_search.cc.o
[ 51%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/isochrone_action.cc.o
[ 51%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/locate_action.cc.o
[ 51%] Built target valhalla-meili
[ 51%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/node_search.cc.o
[ 52%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/route_action.cc.o
[ 52%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/search.cc.o
[ 52%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/trace_route_action.cc.o
[ 52%] Built target valhalla-loki
make: *** [Makefile:156: all] Error 2</pre>

vtk-full
<pre>[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Filters/Core/CMakeFiles/FiltersCore.dir/build.make:429: Filters/Core/CMakeFiles/FiltersCore.dir/vtkContour3DLinearGrid.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:19241: Filters/Core/CMakeFiles/FiltersCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
