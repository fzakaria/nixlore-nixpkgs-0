From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 15.2.2 -> 15.2.3
Date: Fri, 09 Jan 2026 23:27:18 +0000
Message-ID: <474956.c3730964605@nixpkgs.nixlore.dev>
In-Reply-To: <474956@nixpkgs.nixlore.dev>
References: <474956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474956#issuecomment-3730964605
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474956`
Commit: `ce07de72eb3ee27071217e9159b06aed02042fde`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- perl538Packages.Tirex
- perl540Packages.Tirex

  :x: 38 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- ezminc
- itk_5_2
- openmolcas
- otb
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- supercell-wx

  :white_check_mark: 266 packages built:

- ants
- appcsxcad
- armadillo
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- f3d
- f3d.man
- freecad
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gdcm
- gmt
- gnss-sdr
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- in-formant
- itk (itk_5)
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
- openorbitaloptimizer
- openorienteering-mapper
- osmscout-server
- paraview
- parmmg
- parmmg.dev
- pcl
- pdal
- perlPackages.Tirex
- perlPackages.Tirex.devdoc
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
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python312Packages.osmnx
- python312Packages.osmnx.dist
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
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-stac
- python312Packages.rio-stac.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.streamlit-folium
- python312Packages.streamlit-folium.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vtk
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
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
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
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>        Start 329: bad_httpd_config_22
329/333 Test #329: bad_httpd_config_22 ...................................................   Passed    0.03 sec
        Start 330: bad_httpd_config_23
330/333 Test #330: bad_httpd_config_23 ...................................................   Passed    0.03 sec
        Start 331: bad_httpd_config_24
331/333 Test #331: bad_httpd_config_24 ...................................................   Passed    0.03 sec
        Start 332: bad_httpd_config_25
332/333 Test #332: bad_httpd_config_25 ...................................................   Passed    0.03 sec
        Start 333: bad_httpd_config_26
333/333 Test #333: bad_httpd_config_26 ...................................................   Passed    0.03 sec

99% tests passed, 2 tests failed out of 333

Total Test time (real) = 451.74 sec

The following tests FAILED:
	 13 - render_expired_sock_file (Timeout)
	 14 - render_expired_config_sock_file (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

itk_5_2
<pre>[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector+vnl_rational-.cxx.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_double.allsizes-.cxx.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_float.allsizes-.cxx.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+double.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+float.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+int.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+slonglong.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+sshort.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uchar.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uint.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ulonglong.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ushort.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_bignum.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_rational.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+double.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+float.allsizes-.cxx.o
[ 56%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_ref+alltypes.cxx.o
[ 56%] Linking CXX shared library ../../../../../../../lib/libitkvnl-5.2.so
[ 56%] Built target itkvnl
make: *** [Makefile:156: all] Error 2</pre>

openmolcas
<pre>[ 88%] Built target caspt2_obj
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/uncompress2.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/uncompress.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/wfctl_mspd.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/wfctl_sa.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/zstinf_mclr.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/mclr_procedures.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/kap_ci.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/calcaxpzx.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/calcomat.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/ci_ci.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/inpctl_mclr.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/rhs.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/rhs_td.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/wfctl_pdft.F90.o
[ 88%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/wfctl_hess.F90.o
[ 89%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/wfctl_sp.F90.o
[ 89%] Building Fortran object CMakeFiles/mclr/CMakeFiles/mclr_obj.dir/wfctl_td.F90.o
[ 89%] Built target mclr_obj
make: *** [Makefile:136: all] Error 2</pre>

python312Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff500ec4d0&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff500ec4d0&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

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
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 29.97s =</pre>

python312Packages.rioxarray
<pre>/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;netcdf:/build/source/test/test_data/input/PLANET_SCOPE_3D.nc:green&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;5a224134-65ad-4b71-b18c-779e89100c77&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;netcdf:/build/source/test/test_data/input/PLANET_SCOPE_3D.nc:green&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;0b3e2d4a-f2ab-4184-8d28-4573f6e456e8&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:granule_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;ceaf51b1-e1fa-44c5-9731-827adce44883&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:num_observations_1km&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;7355544a-f1db-41e6-b038-5813726e7a44&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;9e0941cb-271b-48f2-aa92-ee584e01b323&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:state_1km_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;ec4a4969-8ed8-47b3-b724-221defc8456c&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;935d91bb-ec29-45c3-819a-13b97cb6b69a&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;7fcc063a-558d-4471-8ff0-3b09b29093d3&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;93b21ac0-ee1f-427d-b759-b6d1beb10aec&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/cnh9qzgxz2bmn6nzkg7asizmsf6qvjvr-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9eac00&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;dc231808-67f3-4dd6-a70b-ba54eceab72a&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()</pre>

python312Packages.sfepy
<pre>  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/setuptools_wrap.py&quot;, line 668, in setup
    cmkr.make(make_args, install_target=cmake_install_target, env=env)
  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/wmb16s8hw1vd25vvidwnncpzq126lcz3-cmake-4.1.2/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /build/source
  Working directory:
    /build/source/_skbuild/linux-x86_64-3.12/cmake-build
Please check the install target is valid and see CMake&#x27;s output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff4867f8f0&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff4867f8f0&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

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
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 27.86s =</pre>

python313Packages.rioxarray
<pre>/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:iobs_res_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;90bba3af-6e24-430c-aa00-c30e0b2eefc8&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:num_observations_500m&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;1dbd1ea1-718a-4412-910e-55ee5d71af82&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;d3d75f56-72d2-45af-8676-2b405c7207f2&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:granule_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;c9542366-98a9-4a2d-afb6-2dc47d34643e&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:state_1km_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;8e612ccf-3815-47c6-8d6a-6d0f6b0ed1a0&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;a139cc3e-793c-41f1-97a9-37d5a45bd756&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;91e0433b-df1e-4583-bff2-48364c4f35b8&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;4ed4129f-41bd-4f66-9d2f-14ec2e9320d7&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SolarZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;f226469c-afa6-42c0-94b2-18bbde4ee4f7&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff5e9be2a0&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:num_observations_1km&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;54aea14e-10b5-46c2-98d8-4c2e0782ed57&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()</pre>

supercell-wx
<pre>/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/format:4678:5: note: candidate 1: &#x27;template&lt;class _Out, class _CharT, class _Context&gt; _Out std::__format::__do_vformat_to(_Out, std::basic_string_view&lt;_CharT&gt;, const std::basic_format_args&lt;_Context&gt;&amp;, const std::locale*)&#x27;
 4678 |     __do_vformat_to(_Out __out, basic_string_view&lt;_CharT&gt; __fmt,
      |     ^~~~~~~~~~~~~~~
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/format:4678:5: note: template argument deduction/substitution failed:
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/format:4845:39: note:   mismatched types &#x27;const std::basic_format_args&lt;_Context&gt;&#x27; and &#x27;int&#x27;
 4845 |       return __format::__do_vformat_to(std::move(__out), __fmt, __args, &amp;__loc);
      |              ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[39/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/actor/mailbox.cpp.o
[40/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/awips/message.cpp.o
[41/777] Building CXX object external/CMakeFiles/imgui.dir/imgui-backend-qt/backends/imgui_impl_qt.cpp.o
[42/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui_draw.cpp.o
[43/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/actor/scheduler.cpp.o
[44/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui_demo.cpp.o
[45/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/awips/significance.cpp.o
[46/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/mbgl-core_autogen/mocs_compilation.cpp.o
[47/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/awips/phenomenon.cpp.o
[48/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui_widgets.cpp.o
[49/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui.cpp.o
[50/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/annotation/annotation_manager.cpp.o
ninja: build stopped: subcommand failed.</pre>
