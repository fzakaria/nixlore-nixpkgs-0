From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.2 -> 3.12.3
Date: Sat, 21 Mar 2026 11:56:44 +0000
Message-ID: <501680.c4103184893@nixpkgs.nixlore.dev>
In-Reply-To: <501680@nixpkgs.nixlore.dev>
References: <501680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501680#issuecomment-4103184893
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

  :x: 153 packages failed to build:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- exhibit
- ezminc
- f3d
- f3d.man
- gdcm
- gplates
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mirtk
- mrtrix
- octavePackages.dicom
- openems
- osmscout-server
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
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
- python313Packages.gdcm
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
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
- python314Packages.gdcm
- python314Packages.itk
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
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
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
- qcsxcad
- qcsxcad.dev
- simpleitk
- therion
- umap
- umap.dist
- valhalla
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full

  :white_check_mark: 153 packages built:

- elmerfem
- entwine
- freecad
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gdalMinimal
- gmt
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.mapping
- openorienteering-mapper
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
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.folium
- python313Packages.folium.dist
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
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.fiona
- python314Packages.fiona.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.gdal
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
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.vtk
- python314Packages.wktutils
- python314Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qgis.man
- qmapshack
- rtabmap
- saga
- sumo
- supercell-wx
- survex
- tunnelx
- udig
- vpv
- vtkWithQt6
- vtk_9_6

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
============================== 1 error in 16.74s ===============================</pre>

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
================= 130 passed, 2 deselected, 2 errors in 33.05s =================</pre>

python313Packages.rioxarray
<pre>/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b01_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;64bd00c8-ae7a-4cc5-9d2c-5197e73b9ca1&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b02_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;fe9bcad8-8ae0-4964-bd7e-34ee6960d1f6&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:sur_refl_b03_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;1ce995a5-6c3b-4e4d-bca8-c582a9715467&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_500m_2D:num_observations_500m&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;6674c3ff-2389-4aff-9c66-0c662953a06b&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:Range_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;925e23df-5a9d-4841-9fa1-51169e2c80b3&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:granule_pnt_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;953013c2-f558-4f33-8130-ee33955f77a1&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:state_1km_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;b7a19ffd-9ae6-4a59-b7f1-8dd525090f1a&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorZenith_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;6110d293-29e9-418a-8ea5-27a48d921954&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:SensorAzimuth_1&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;a4dd86a3-a4ad-459e-b646-f1bac7fc0fc0&#x27;), but file is not already closed. This may indicate a bug.
  gc.collect()
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:33: RuntimeWarning: deallocating CachingFileManager(&lt;function open at 0x7fff9e132980&gt;, &#x27;HDF4_EOS:EOS_GRID:/build/source/test/test_data/input/MOD09GA.A2008296.h14v17.006.2015181011753.hdf:MODIS_Grid_1km_2D:num_observations_1km&#x27;, mode=&#x27;r&#x27;, kwargs={&#x27;sharing&#x27;: False}, manager_id=&#x27;a4d3bac7-63d6-41e6-a9fb-41fa1d3e1759&#x27;), but file is not already closed. This may indicate a bug.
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
============================== 1 error in 24.97s ===============================</pre>

python314Packages.rasterio
<pre>tests/test_scale_offset.py ........                                      [ 13%]
tests/test_band_masks.py ...........                                     [ 13%]
tests/test_open_sharing.py ..                                            [ 14%]
tests/test_rio_insp.py ....                                              [ 14%]
tests/test_data_paths.py ..                                              [ 14%]
tests/test_mask_creation.py x....                                        [ 14%]
tests/test_show_versions.py ....                                         [ 15%]
tests/test_revolvingdoor.py .                                            [ 15%]
tests/test_mask.py .......................                               [ 16%]
tests/test_overviews.py ..............                                   [ 17%]
tests/test_units.py ....                                                 [ 17%]
tests/test_merge.py ..................X                                  [ 18%]
tests/test_tools.py ..                                                   [ 18%]
tests/test_rio_calc.py .............                                     [ 19%]
tests/test_nodata.py ......                                              [ 20%]
tests/test_int8.py .....                                                 [ 20%]
tests/test_process_pool_executor.py ..                                   [ 20%]
tests/test_statistics.py .......                                         [ 21%]
tests/test_band.py .                                                     [ 21%]
tests/test_memoryfile.py Fatal Python error: /nix/store/c07ils6pi5i7sq018adzwsz1jfl6ipky-pytest-check-hook/nix-support/setup-hook: line 23:  1330 Segmentation fault         (core dumped) /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

valhalla
<pre>[ 47%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/candidate_search.cc.o
[ 47%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/match_route.cc.o
make[1]: *** [CMakeFiles/Makefile2:1836: src/mjolnir/CMakeFiles/valhalla-mjolnir.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 48%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/reach.cc.o
[ 48%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/matrix_action.cc.o
[ 48%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/transition_cost_model.cc.o
[ 49%] Building CXX object src/meili/CMakeFiles/valhalla-meili.dir/viterbi_search.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/status_action.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/transit_available_action.cc.o
[ 50%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/polygon_search.cc.o
[ 51%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/isochrone_action.cc.o
[ 51%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/locate_action.cc.o
[ 51%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/node_search.cc.o
[ 51%] Built target valhalla-meili
[ 52%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/route_action.cc.o
[ 52%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/search.cc.o
[ 52%] Building CXX object src/loki/CMakeFiles/valhalla-loki.dir/trace_route_action.cc.o
[ 52%] Built target valhalla-loki
make: *** [Makefile:156: all] Error 2</pre>

vtk
<pre>[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Filters/Core/CMakeFiles/FiltersCore.dir/build.make:429: Filters/Core/CMakeFiles/FiltersCore.dir/vtkContour3DLinearGrid.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:7845: Filters/Core/CMakeFiles/FiltersCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

vtk-full
<pre>[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkIndexedArrayInstantiate_long_long.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkIndexedImplicitBackendInstantiate_long_long.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkSOADataArrayTemplateInstantiate_long_long.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkStdFunctionArrayInstantiate_long_long.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointBackendInstantiate_long_long.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointArrayInstantiate_long_long.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkTypedDataArrayInstantiate_long_long.cxx.o
[  9%] Building CXX object Common/Core/CMakeFiles/CommonCore.dir/vtkGenericDataArrayValueRangeInstantiate_long_long.cxx.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Common/Core/CMakeFiles/CommonCore.dir/build.make:2753: Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointArrayInstantiate_float.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Common/Core/CMakeFiles/CommonCore.dir/build.make:3117: Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointArrayInstantiate_long.cxx.o] Error 1
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Common/Core/CMakeFiles/CommonCore.dir/build.make:2935: Common/Core/CMakeFiles/CommonCore.dir/vtkStructuredPointArrayInstantiate_int.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:18625: Common/Core/CMakeFiles/CommonCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
