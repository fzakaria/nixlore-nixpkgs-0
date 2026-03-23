From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.7.1 -> 9.8.0
Date: Mon, 23 Mar 2026 19:07:39 +0000
Message-ID: <498606.c4113046835@nixpkgs.nixlore.dev>
In-Reply-To: <498606@nixpkgs.nixlore.dev>
References: <498606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498606#issuecomment-4113046835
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

  :x: 50 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- gplates
- openems
- osmscout-server
- otb
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.momepy
- python313Packages.momepy.dist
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
- python314Packages.labelbox
- python314Packages.labelbox.dist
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
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- valhalla

  :white_check_mark: 296 packages built:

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
<pre>        Start 329: bad_httpd_config_22
329/333 Test #329: bad_httpd_config_22 ...................................................   Passed    0.02 sec
        Start 330: bad_httpd_config_23
330/333 Test #330: bad_httpd_config_23 ...................................................   Passed    0.03 sec
        Start 331: bad_httpd_config_24
331/333 Test #331: bad_httpd_config_24 ...................................................   Passed    0.04 sec
        Start 332: bad_httpd_config_25
332/333 Test #332: bad_httpd_config_25 ...................................................   Passed    0.03 sec
        Start 333: bad_httpd_config_26
333/333 Test #333: bad_httpd_config_26 ...................................................   Passed    0.02 sec

99% tests passed, 2 tests failed out of 333

Total Test time (real) = 482.68 sec

The following tests FAILED:
         13 - render_expired_sock_file (Timeout)
         14 - render_expired_config_sock_file (Timeout)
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
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...09a4d00&gt;, ...] == [&lt;cartopy.mpl...09a4d00&gt;, ...]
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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 24.44s =</pre>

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
=============================== 1 error in 4.58s ===============================</pre>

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
================= 130 passed, 2 deselected, 2 errors in 6.42s ==================</pre>

python313Packages.opensfm
<pre>&gt;       m.capture_time.value = np.random.rand(1)
        ^^^^^^^^^^^^^^^^^^^^
E       TypeError: (): incompatible function arguments. The following argument types are supported:
E           1. (arg0: opensfm.pymap.ShotMeasurementDouble, arg1: typing.SupportsFloat) -&gt; None
E
E       Invoked with: &lt;opensfm.pymap.ShotMeasurementDouble object at 0x7fff8d376270&gt;, array([ 0.12615444])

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
=========== 10 failed, 239 passed, 2 deselected in 73.60s (0:01:13) ============</pre>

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
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 572.61s (0:09:32) =</pre>

python313Packages.rioxarray
<pre>/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b01_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;bf22184a-ebbf-4cd3-9b95-e451be0d06e4&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b02_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;518c8eb7-d48b-4842-a9f0-a8d9630fb6cf&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b03_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;6d3675ac-799a-4fa9-ae22-4d49d8fef0af&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:num_observations_500m&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;711d776d-7c4e-420f-8117-ce4f5e2ac389&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;e69f2a17-a85b-43cf-8a68-fdbe55dc9ab4&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:granule_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;fcf3b4b4-1e27-4c39-904e-1a53a8f882a1&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:state_1km_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;8a38a9c2-9c40-4079-b73f-eada7586d59c&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;1f85d482-5f1e-4da6-b70b-c48be8dff9d2&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;49d5db15-9d8d-4ad9-91e6-6ea7bb96bd0c&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e112980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:num_observations_1km&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;5c7b6eea-30b7-4cd8-8ccf-459cc22ba27b&#x27;), but file is not already closed. This may indicate a bug.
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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 24.48s =</pre>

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
=============================== 1 error in 4.28s ===============================</pre>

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
================= 130 passed, 2 deselected, 2 errors in 5.88s ==================</pre>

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
=========== 11 failed, 238 passed, 2 deselected in 75.01s (0:01:15) ============</pre>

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
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 1598.89s (0:26:38) =</pre>

python314Packages.rioxarray
<pre>/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:num_observations_1km&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;8cf85d68-2ce1-4230-8c12-cc4d24b7adb1&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:granule_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;fa594abe-1223-4976-8124-d5b70a1fdda3&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:state_1km_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;fa6e0d30-6a2b-4340-acde-030e3cd568b8&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;699a2f99-604e-44d5-9851-0aa541f7e20d&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;05c14abf-9ec6-4e09-b7e1-ee2e8c65e9cb&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;10c8059d-9646-4dce-b09a-9747f24f9ade&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;8b8f7112-085a-4a23-985e-9138bdeb6ad7&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;e70cda2a-4bef-4a93-b2a9-f85e19e47546&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:gflags_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;7aaf24bf-7983-4565-8b83-e722d6cf5f55&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9db3de80&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:orbit_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;f26ab460-f991-4e20-983a-bee6ce4d122f&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()</pre>

valhalla
<pre>[ 36%] Building CXX object src/odin/CMakeFiles/valhalla-odin.dir/enhancedtrippath.cc.o
[ 36%] Building CXX object src/odin/CMakeFiles/valhalla-odin.dir/maneuver.cc.o
[ 37%] Building CXX object src/odin/CMakeFiles/valhalla-odin.dir/maneuversbuilder.cc.o
[ 37%] Building CXX object src/odin/CMakeFiles/valhalla-odin.dir/narrative_builder_factory.cc.o
[ 38%] Building CXX object src/odin/CMakeFiles/valhalla-odin.dir/narrativebuilder.cc.o
[ 38%] Built target valhalla-baldr
[ 38%] Compiling lua/graph.lua to graph_lua_proc.h
[ 38%] Compiling lua/admin.lua to admin_lua_proc.h
[ 39%] Building CXX object src/mjolnir/CMakeFiles/valhalla-mjolnir.dir/admin.cc.o
In file included from /build/source/src/mjolnir/admin.cc:1:
/build/source/valhalla/mjolnir/admin.h:8:10: fatal error: boost/geometry/multi/geometries/multi_polygon.hpp: No such file or directory
    8 | #include &lt;boost/geometry/multi/geometries/multi_polygon.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/mjolnir/CMakeFiles/valhalla-mjolnir.dir/build.make:87: src/mjolnir/CMakeFiles/valhalla-mjolnir.dir/admin.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1836: src/mjolnir/CMakeFiles/valhalla-mjolnir.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 39%] Building CXX object src/odin/CMakeFiles/valhalla-odin.dir/util.cc.o
[ 39%] Built target valhalla-odin
make: *** [Makefile:156: all] Error 2</pre>
