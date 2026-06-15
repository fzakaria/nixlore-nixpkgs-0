From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.4 -> 3.13.1
Date: Mon, 15 Jun 2026 07:40:33 +0000
Message-ID: <518799.c4705647155@nixpkgs.nixlore.dev>
In-Reply-To: <518799@nixpkgs.nixlore.dev>
References: <518799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518799#issuecomment-4705647155
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518799`
Commit: `959953143a3cf335d81e15da5a631b9f3965a85d`

---
### `x86_64-linux`

  :x: 156 packages failed to build:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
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
- freecad
- froide
- gdalMinimal
- gdcm
- gplates
- grass
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mirtk
- mrtrix
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- octavePackages.dicom
- openems
- optiland
- otb
- overturemaps
- paraview
- parmmg
- pcl
- pdal
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresql18Packages.postgis
- pyspread
- python313Packages.bsuite
- python313Packages.cartopy
- python313Packages.dicom2nifti
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.drf-extra-fields
- python313Packages.emmiai-noether
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fiona
- python313Packages.firedrake
- python313Packages.folium
- python313Packages.gdcm
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.gstools
- python313Packages.inequality
- python313Packages.itk
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.ngff-zarr
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pykrige
- python313Packages.pymedio
- python313Packages.pyogrio
- python313Packages.pyotb
- python313Packages.pyradiomics
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.shimmy
- python313Packages.simpleitk
- python313Packages.streamlit-folium
- python313Packages.torchio
- python313Packages.vmas
- python313Packages.vtk
- python313Packages.wktutils
- python314Packages.bsuite
- python314Packages.cartopy
- python314Packages.dicom2nifti
- python314Packages.emmiai-noether
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fiona
- python314Packages.firedrake
- python314Packages.folium
- python314Packages.gdcm
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.gstools
- python314Packages.inequality
- python314Packages.itk
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ngff-zarr
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.pykrige
- python314Packages.pymedio
- python314Packages.pyogrio
- python314Packages.pyotb
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.streamlit-folium
- python314Packages.torchio
- python314Packages.vtk
- python314Packages.wktutils
- qcsxcad
- qgis
- qgis-ltr
- rtabmap
- saga
- simpleitk
- supercell-wx
- therion
- umap
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6

  :white_check_mark: 44 packages built:

- brlcad
- froide-govplan
- gdal (python313Packages.gdal)
- gmt
- haskellPackages.hgdal
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- mysql-workbench
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.mapping
- openorienteering-mapper
- osmscout-server
- perlPackages.Tirex (perl5Packages.Tirex)
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.morecantile
- python313Packages.pygmt
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap5
- python314Packages.drf-extra-fields
- python314Packages.gdal
- python314Packages.morecantile
- python314Packages.netbox-documents
- python314Packages.pygmt
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- pytrainer
- qmapshack
- sumo
- survex
- tunnelx
- udig
- valhalla

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>
The following tests FAILED:
	 13 - render_expired_sock_file (Timeout)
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
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

gdalMinimal
<pre>            gdal.VSIStatL(tmp_path / &quot;simple_sharding.zarr&quot; / &quot;zarr.json.gmac&quot;) is not None
        )
E       AssertionError: assert None is not None
E        +  where None = &lt;function VSIStatL at 0x7ffff6356c00&gt;(((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_zarr_read_simple_sharding0&#x27;) / &#x27;simple_sharding.zarr&#x27;) / &#x27;zarr.json.gmac&#x27;))
E        +    where &lt;function VSIStatL at 0x7ffff6356c00&gt; = gdal.VSIStatL

/build/source/build/autotest/gdrivers/zarr_driver.py:6420: AssertionError
=============================== warnings summary ===============================
pyscripts/gdal2tiles/test_logger.py::test_gdal2tiles_logger
pyscripts/gdal2tiles/test_vsimem.py::test_gdal2tiles_vsimem
  /nix/store/6q3pzrvnx9b1r80sz6hqqhrazkkpvqlb-gdal-minimal-3.13.1/lib/python3.13/site-packages/osgeo_utils/gdal2tiles.py:4749: DeprecationWarning: --legacy mode is deprecated and will be removed in GDAL 3.15. If you find yourself to need legacy mode and cannot find workarounds using &#x27;gdal raster tile&#x27;, please file a ticket at https://github.com/OSGeo/GDAL
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED gdrivers/zarr_driver.py::test_zarr_read_simple_sharding - AssertionError: assert None is not None
 +  where None = &lt;function VSIStatL at 0x7ffff6356c00&gt;(((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_zarr_read_simple_sharding0&#x27;) / &#x27;simple_sharding.zarr&#x27;) / &#x27;zarr.json.gmac&#x27;))
 +    where &lt;function VSIStatL at 0x7ffff6356c00&gt; = gdal.VSIStatL
= 1 failed, 18686 passed, 3714 skipped, 46 deselected, 5 xfailed, 2 warnings in 955.16s (0:15:55) =
100 - done.</pre>

gplates
<pre>      |                                          ~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             CSLConstList {aka const char* const*}
/build/source/src/file-io/GdalRasterWriter.cc: In function &#x27;std::vector&lt;GPlatesPropertyValues::RasterType::Type&gt; {anonymous}::get_supported_band_types(const char*)&#x27;:
/build/source/src/file-io/GdalRasterWriter.cc:138:61: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  138 |                 char **driver_metadata = driver-&gt;GetMetadata();
      |                                          ~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             CSLConstList {aka const char* const*}
/build/source/src/file-io/GdalRasterWriter.cc: In constructor &#x27;GPlatesFileIO::GDALRasterWriter::GDALRasterWriter(const QString&amp;, const GPlatesFileIO::RasterWriter::FormatInfo&amp;, unsigned int, unsigned int, unsigned int, GPlatesPropertyValues::RasterType::Type, bool)&#x27;:
/build/source/src/file-io/GdalRasterWriter.cc:440:65: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  440 |         char **file_driver_metadata = d_file_driver-&gt;GetMetadata();
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                                 |
      |                                                                 CSLConstList {aka const char* const*}
[ 25%] Building CXX object src/CMakeFiles/gplates-lib.dir/file-io/GMTFormatDeformationExport.cc.o
make[2]: *** [src/CMakeFiles/gplates-lib.dir/build.make:3507: src/CMakeFiles/gplates-lib.dir/file-io/GdalRasterWriter.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:600: src/CMakeFiles/gplates-lib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

pdal
<pre>      |                     ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
      |                                      |
      |                                      CSLConstList {aka const char* const*}
make[2]: *** [CMakeFiles/pdalcpp.dir/build.make:3789: CMakeFiles/pdalcpp.dir/pdal/private/gdal/Raster.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/vendor/eigen/Eigen/SVD:36,
                 from /build/source/vendor/eigen/Eigen/Dense:5,
                 from /build/source/pdal/private/MathUtils.hpp:45,
                 from /build/source/pdal/private/MathUtils.cpp:46:
In member function &#x27;Eigen::SVDBase&lt;MatrixType&gt;::Index Eigen::SVDBase&lt;MatrixType&gt;::rank() const [with Derived = Eigen::JacobiSVD&lt;Eigen::Matrix&lt;double, 3, 3&gt;, 2&gt;]&#x27;,
    inlined from &#x27;uint8_t pdal::math::computeRank(const pdal::PointView&amp;, const pdal::PointIdList&amp;, double)&#x27; at /build/source/pdal/private/MathUtils.cpp:204:41:
/build/source/vendor/eigen/Eigen/src/SVD/SVDBase.h:154:15: warning: &#x27;svd.Eigen::JacobiSVD&lt;Eigen::Matrix&lt;double, 3, 3, 0, 3, 3&gt;, 2&gt;::&lt;unnamed&gt;.Eigen::SVDBase&lt;Eigen::JacobiSVD&lt;Eigen::Matrix&lt;double, 3, 3&gt;, 2&gt; &gt;::m_nonzeroSingularValues&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  154 |     Index i = m_nonzeroSingularValues-1;
      |               ^~~~~~~~~~~~~~~~~~~~~~~
/build/source/pdal/private/MathUtils.cpp: In function &#x27;uint8_t pdal::math::computeRank(const pdal::PointView&amp;, const pdal::PointIdList&amp;, double)&#x27;:
/build/source/pdal/private/MathUtils.cpp:201:25: note: &#x27;svd&#x27; declared here
  201 |     JacobiSVD&lt;Matrix3d&gt; svd(B);
      |                         ^~~
make[1]: *** [CMakeFiles/Makefile2:1052: CMakeFiles/pdalcpp.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

python313Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...0048050&gt;, ...] == [&lt;cartopy.mpl...0048050&gt;, ...]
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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 101.11s (0:01:41) =</pre>

python313Packages.fiona
<pre>DEBUG    fiona.collection:collection.py:662 Stopped session
=============================== warnings summary ===============================
../../nix/store/5s9zxlkplh4bkr0ldw2d2b27qb4my9rb-python3.13-fiona-1.10.1/lib/python3.13/site-packages/fiona/_vendor/snuggs.py:161
  /nix/store/5s9zxlkplh4bkr0ldw2d2b27qb4my9rb-python3.13-fiona-1.10.1/lib/python3.13/site-packages/fiona/_vendor/snuggs.py:161: PyparsingDeprecationWarning: &#x27;oneOf&#x27; deprecated - use &#x27;one_of&#x27;
    op = oneOf(&quot; &quot;.join(op_map.keys())).set_parse_action(

../../nix/store/5s9zxlkplh4bkr0ldw2d2b27qb4my9rb-python3.13-fiona-1.10.1/lib/python3.13/site-packages/fiona/_vendor/snuggs.py:180
  /nix/store/5s9zxlkplh4bkr0ldw2d2b27qb4my9rb-python3.13-fiona-1.10.1/lib/python3.13/site-packages/fiona/_vendor/snuggs.py:180: PyparsingDeprecationWarning: &#x27;oneOf&#x27; deprecated - use &#x27;one_of&#x27;
    higher_func = oneOf(&quot; &quot;.join(higher_func_map.keys())).set_parse_action(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_collection.py::test_open_kwargs - assert &#x27;&quot;coordinates&quot;: [ [ [ -111.74, 42.0 ], [ -111.66, 42.0 ]&#x27; in &#x27;{\n&quot;ty...
FAILED tests/test_fio_rm.py::test_remove[GeoJSON] - assert 1 == 0
FAILED tests/test_remove.py::test_remove[GeoJSON-path-True] - fiona.errors.DatasetDeleteError: Driver does not support dataset removal op...
FAILED tests/test_remove.py::test_remove[GeoJSON-path-False] - fiona.errors.DatasetDeleteError: Driver does not support dataset removal op...
FAILED tests/test_remove.py::test_remove[GeoJSON-collection-True] - fiona.errors.DatasetDeleteError: Driver does not support dataset removal op...
FAILED tests/test_remove.py::test_remove[GeoJSON-collection-False] - fiona.errors.DatasetDeleteError: Driver does not support dataset removal op...
FAILED tests/test_subtypes.py::test_write_bool_subtype - assert &#x27;&quot;bool&quot;: true&#x27; in &#x27;{\n&quot;type&quot;: &quot;FeatureCollection&quot;,\n&quot;name&quot;: &quot;test_wr...
= 7 failed, 1463 passed, 11 skipped, 580 deselected, 1 xfailed, 2 warnings in 97.55s (0:01:37) =</pre>

python313Packages.pyogrio
<pre>        filename = tmp_path / &quot;test.geojson&quot;

        # default nan_as_null=True
        write(filename, geometry, field_data, fields, **meta)
        with open(filename) as f:
            content = f.read()
&gt;       assert &#x27;{ &quot;col&quot;: null }&#x27; in content
E       assert &#x27;{ &quot;col&quot;: null }&#x27; in &#x27;{\n&quot;type&quot;: &quot;FeatureCollection&quot;,\n&quot;name&quot;: &quot;test&quot;,\n&quot;crs&quot;: { &quot;type&quot;: &quot;name&quot;, &quot;properties&quot;: { &quot;name&quot;: &quot;urn:ogc:def:crs:O...[0.0,0.0]}},\n{&quot;type&quot;:&quot;Feature&quot;,&quot;properties&quot;:{&quot;col&quot;:null},&quot;geometry&quot;:{&quot;type&quot;:&quot;Point&quot;,&quot;coordinates&quot;:[0.0,0.0]}}\n]\n}\n&#x27;

pyogrio/tests/test_raw_io.py:1057: AssertionError
=============================== warnings summary ===============================
pyogrio/tests/test_raw_io.py::test_write_gdalclose_error
  /build/source/pyogrio/raw.py:733: RuntimeWarning: HTTP response code on https://non-existing-bucket.s3.us-east-1.amazonaws.com/test.geojson: 0
    ogr_write(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyogrio/tests/test_raw_io.py::test_write_float_nan_null[float32] - assert &#x27;{ &quot;col&quot;: null }&#x27; in &#x27;{\n&quot;type&quot;: &quot;FeatureCollection&quot;,\n&quot;name&quot;: &quot;test...
FAILED pyogrio/tests/test_raw_io.py::test_write_float_nan_null[float64] - assert &#x27;{ &quot;col&quot;: null }&#x27; in &#x27;{\n&quot;type&quot;: &quot;FeatureCollection&quot;,\n&quot;name&quot;: &quot;test...
===== 2 failed, 304 passed, 69 skipped, 6 deselected, 1 warning in 49.07s ======</pre>

python314Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...b6aec80&gt;, ...] == [&lt;cartopy.mpl...b6aec80&gt;, ...]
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
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 79.34s (0:01:19) =</pre>

python314Packages.fiona
<pre>DEBUG    fiona.collection:collection.py:662 Stopped session
=============================== warnings summary ===============================
../../nix/store/aixmjbcl01s6pw8qcmqi0vd0b7swnk51-python3.14-fiona-1.10.1/lib/python3.14/site-packages/fiona/_vendor/snuggs.py:161
  /nix/store/aixmjbcl01s6pw8qcmqi0vd0b7swnk51-python3.14-fiona-1.10.1/lib/python3.14/site-packages/fiona/_vendor/snuggs.py:161: PyparsingDeprecationWarning: &#x27;oneOf&#x27; deprecated - use &#x27;one_of&#x27;
    op = oneOf(&quot; &quot;.join(op_map.keys())).set_parse_action(

../../nix/store/aixmjbcl01s6pw8qcmqi0vd0b7swnk51-python3.14-fiona-1.10.1/lib/python3.14/site-packages/fiona/_vendor/snuggs.py:180
  /nix/store/aixmjbcl01s6pw8qcmqi0vd0b7swnk51-python3.14-fiona-1.10.1/lib/python3.14/site-packages/fiona/_vendor/snuggs.py:180: PyparsingDeprecationWarning: &#x27;oneOf&#x27; deprecated - use &#x27;one_of&#x27;
    higher_func = oneOf(&quot; &quot;.join(higher_func_map.keys())).set_parse_action(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_collection.py::test_open_kwargs - assert &#x27;&quot;coordinates&quot;: [ [ [ -111.74, 42.0 ], [ -111.66, 42.0 ]&#x27; in &#x27;{\n&quot;ty...
FAILED tests/test_fio_rm.py::test_remove[GeoJSON] - assert 1 == 0
FAILED tests/test_remove.py::test_remove[GeoJSON-path-True] - fiona.errors.DatasetDeleteError: Driver does not support dataset removal op...
FAILED tests/test_remove.py::test_remove[GeoJSON-path-False] - fiona.errors.DatasetDeleteError: Driver does not support dataset removal op...
FAILED tests/test_remove.py::test_remove[GeoJSON-collection-True] - fiona.errors.DatasetDeleteError: Driver does not support dataset removal op...
FAILED tests/test_remove.py::test_remove[GeoJSON-collection-False] - fiona.errors.DatasetDeleteError: Driver does not support dataset removal op...
FAILED tests/test_subtypes.py::test_write_bool_subtype - assert &#x27;&quot;bool&quot;: true&#x27; in &#x27;{\n&quot;type&quot;: &quot;FeatureCollection&quot;,\n&quot;name&quot;: &quot;test_wr...
= 7 failed, 1463 passed, 11 skipped, 580 deselected, 1 xfailed, 2 warnings in 81.86s (0:01:21) =</pre>

python314Packages.pyogrio
<pre>        filename = tmp_path / &quot;test.geojson&quot;

        # default nan_as_null=True
        write(filename, geometry, field_data, fields, **meta)
        with open(filename) as f:
            content = f.read()
&gt;       assert &#x27;{ &quot;col&quot;: null }&#x27; in content
E       assert &#x27;{ &quot;col&quot;: null }&#x27; in &#x27;{\n&quot;type&quot;: &quot;FeatureCollection&quot;,\n&quot;name&quot;: &quot;test&quot;,\n&quot;crs&quot;: { &quot;type&quot;: &quot;name&quot;, &quot;properties&quot;: { &quot;name&quot;: &quot;urn:ogc:def:crs:O...[0.0,0.0]}},\n{&quot;type&quot;:&quot;Feature&quot;,&quot;properties&quot;:{&quot;col&quot;:null},&quot;geometry&quot;:{&quot;type&quot;:&quot;Point&quot;,&quot;coordinates&quot;:[0.0,0.0]}}\n]\n}\n&#x27;

pyogrio/tests/test_raw_io.py:1057: AssertionError
=============================== warnings summary ===============================
pyogrio/tests/test_raw_io.py::test_write_gdalclose_error
  /build/source/pyogrio/raw.py:733: RuntimeWarning: HTTP response code on https://non-existing-bucket.s3.us-east-1.amazonaws.com/test.geojson: 0
    ogr_write(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyogrio/tests/test_raw_io.py::test_write_float_nan_null[float32] - assert &#x27;{ &quot;col&quot;: null }&#x27; in &#x27;{\n&quot;type&quot;: &quot;FeatureCollection&quot;,\n&quot;name&quot;: &quot;test...
FAILED pyogrio/tests/test_raw_io.py::test_write_float_nan_null[float64] - assert &#x27;{ &quot;col&quot;: null }&#x27; in &#x27;{\n&quot;type&quot;: &quot;FeatureCollection&quot;,\n&quot;name&quot;: &quot;test...
===== 2 failed, 304 passed, 69 skipped, 6 deselected, 1 warning in 31.32s ======</pre>

vpv
<pre>[ 88%] Building CXX object CMakeFiles/libvpv.dir/src/icons.cpp.o
[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/OpenGLDebug.cpp.o
[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/collection_expression.cpp.o
[ 90%] Building CXX object CMakeFiles/libvpv.dir/src/strutils.cpp.o
[ 91%] Building CXX object CMakeFiles/libvpv.dir/src/globals.cpp.o
[ 92%] Building CXX object CMakeFiles/libvpv.dir/src/dragndrop.cpp.o
[ 92%] Building C object CMakeFiles/libvpv.dir/external/imgui/examples/libs/gl3w/GL/gl3w.c.o
[ 93%] Building CXX object CMakeFiles/libvpv.dir/luafiles.cpp.o
[ 94%] Building CXX object CMakeFiles/libvpv.dir/src/FuzzyFinder.cpp.o
[ 95%] Building C object CMakeFiles/libvpv.dir/src/wrapplambda.c.o
/build/source/src/ImageCollection.cpp: In function &#x27;std::vector&lt;std::filesystem::__cxx11::path&gt; unpack_gdal_subdatasets(const std::string&amp;)&#x27;:
/build/source/src/ImageCollection.cpp:376:40: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  376 |     char** subdatasets = g-&gt;GetMetadata(&quot;SUBDATASETS&quot;);
      |                          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
      |                                        |
      |                                        CSLConstList {aka const char* const*}
make[2]: *** [CMakeFiles/libvpv.dir/build.make:359: CMakeFiles/libvpv.dir/src/ImageCollection.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1239: CMakeFiles/libvpv.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
