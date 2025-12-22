From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: 4.3.0 -> 4.4.0
Date: Mon, 22 Dec 2025 09:25:03 +0000
Message-ID: <447633.c3681191578@nixpkgs.nixlore.dev>
In-Reply-To: <447633@nixpkgs.nixlore.dev>
References: <447633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447633#issuecomment-3681191578
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447633`
Commit: `8b41dbacbfdf41224cbc0ca45f6e5a95a2d3458e`

---
### `x86_64-linux`

  :fast_forward: 16 packages marked as broken and skipped:

- python312Packages.froide
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.froide
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 11 packages failed to build:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- mrtrix
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist

  :white_check_mark: 380 packages built:

- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- expliot
- expliot.dist
- ezminc
- f3d
- f3d.man
- freecad
- gdal (python313Packages.gdal)
- gdcm
- gmt
- gnudatalanguage
- gplates
- grass
- h5utils
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- hdf4
- hdf4.bin
- hdf4.dev
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mirtk
- mysql-workbench
- octavePackages.dicom
- octavePackages.mapping
- openems
- openorienteering-mapper
- osmscout-server
- otb
- paraview
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.dipy
- python312Packages.dipy.dist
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
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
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
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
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
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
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
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.dipy
- python313Packages.dipy.dist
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
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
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
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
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
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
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
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- pytrainer
- pytrainer.dist
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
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
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

ants
<pre>warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
In file included from /build/source/Examples/ImageMathHelper3D.cxx:1:
/build/source/Examples/ImageMath_Templates.hxx: In function &#x27;int ants::ReplicateDisplacement(int, char**) [with unsigned int ImageDimension = 3]&#x27;:
/build/source/Examples/ImageMath_Templates.hxx:10606:40: warning: &#x27;vec.itk::Vector&lt;float, 4&gt;::itk::FixedArray&lt;float, 4&gt;.itk::FixedArray&lt;float, 4&gt;::m_InternalArray[3]&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
10606 |   typename VectorRImageType::PixelType vec;
      |                                        ^~~
g++: fatal error: Terminated signal terminated program cc1plus
compilation terminated.
make[2]: *** [Examples/CMakeFiles/antsUtilities.dir/build.make:149: Examples/CMakeFiles/antsUtilities.dir/antsRegistration3DFloat.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:730: Examples/CMakeFiles/antsUtilities.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

apacheHttpdPackages.mod_tile
<pre>21/25 Test #19: status_and_dirty_webp ............   Passed    2.22 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.00 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.03 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.01 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.02 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 231.88 sec

The following tests FAILED:
	  6 - render_expired (Timeout)
	  7 - render_list (Timeout)
	  8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

python312Packages.rioxarray
<pre>  File &quot;/nix/store/qijzbxvzb5k3phka4hipbw66ykp3qspl-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/qijzbxvzb5k3phka4hipbw66ykp3qspl-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/qijzbxvzb5k3phka4hipbw66ykp3qspl-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/qijzbxvzb5k3phka4hipbw66ykp3qspl-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/qijzbxvzb5k3phka4hipbw66ykp3qspl-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/qijzbxvzb5k3phka4hipbw66ykp3qspl-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/qijzbxvzb5k3phka4hipbw66ykp3qspl-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/qijzbxvzb5k3phka4hipbw66ykp3qspl-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: rasterio._err, rasterio._filepath, rasterio._version, rasterio._env, rasterio.crs, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, rasterio._transform, rasterio._base, rasterio._features, rasterio._warp, rasterio._io, rasterio._vsiopener, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, cftime._cftime, pyproj._compat, pyproj._context, pyproj._network, pyproj._version, pyproj._geod, pyproj.list, pyproj._crs, pyproj.database, pyproj._transformer, pyproj._sync, yaml._yaml, netCDF4._netCDF4 (total: 75)
/nix/store/a0pl7jpnvlkyf8vx64l40a7yh1wqkagy-pytest-check-hook/nix-support/setup-hook: line 23:   229 Segmentation fault         /nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.rioxarray
<pre>  File &quot;/nix/store/bjp0l4kpk690mi30bpfx2pjw1nhwibr9-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/bjp0l4kpk690mi30bpfx2pjw1nhwibr9-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/bjp0l4kpk690mi30bpfx2pjw1nhwibr9-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/bjp0l4kpk690mi30bpfx2pjw1nhwibr9-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/bjp0l4kpk690mi30bpfx2pjw1nhwibr9-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/bjp0l4kpk690mi30bpfx2pjw1nhwibr9-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/bjp0l4kpk690mi30bpfx2pjw1nhwibr9-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/bjp0l4kpk690mi30bpfx2pjw1nhwibr9-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: rasterio._err, rasterio._filepath, rasterio._version, rasterio._env, rasterio.crs, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, rasterio._transform, rasterio._base, rasterio._features, rasterio._warp, rasterio._io, rasterio._vsiopener, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, cftime._cftime, pyproj._compat, pyproj._context, pyproj._network, pyproj._version, pyproj._geod, pyproj.list, pyproj._crs, pyproj.database, pyproj._transformer, pyproj._sync, yaml._yaml, netCDF4._netCDF4 (total: 75)
/nix/store/53hhz0y5jzlg353n0dxsjx73iyi644xp-pytest-check-hook/nix-support/setup-hook: line 23:   229 Segmentation fault         /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
