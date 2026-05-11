From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.8.0 -> 9.8.1
Date: Mon, 11 May 2026 06:33:29 +0000
Message-ID: <509645.c4418107987@nixpkgs.nixlore.dev>
In-Reply-To: <509645@nixpkgs.nixlore.dev>
References: <509645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509645#issuecomment-4418107987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509645`
Commit: `9ee7d6e54c1c6e29e63f97addf941db119348d84`

---
### `x86_64-linux`

  :x: 55 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- gplates
- mrtrix
- paraview
- parmmg
- parmmg.dev
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.opensfm
- python314Packages.opensfm.dist
- python314Packages.optiland
- python314Packages.optiland.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.vtk
- vtk-full
- vtk_9_6

  :white_check_mark: 315 packages built:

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
- mysql-workbench
- nominatim
- nominatim.dist
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
- octavePackages.octproj
- openems
- openorienteering-mapper
- optiland
- osm2pgsql
- osmscout-server
- ossim
- otb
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
- pyspread
- pyspread.dist
- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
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
- python313Packages.labelbox
- python313Packages.labelbox.dist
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
- python313Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.ngff-zarr
- python313Packages.ngff-zarr.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.optiland
- python313Packages.optiland.dist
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
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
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
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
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
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.basemap
- python314Packages.basemap.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fiona
- python314Packages.fiona.dist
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
- python314Packages.labelbox
- python314Packages.labelbox.dist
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
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.ngff-zarr
- python314Packages.ngff-zarr.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.pandera
- python314Packages.pandera.dist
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
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyproj
- python314Packages.pyproj.dist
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
- qgis-ltr.man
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
- valhalla
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtkWithQt6
- xastir
- xygrib

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
/build/source/src/store_file.c: In function &#x27;file_tile_read&#x27;:
/build/source/src/store_file.c:82:74: warning: &#x27;%s&#x27; directive output may be truncated writing up to 4095 bytes into a region of size 4071 [-Wformat-truncation=]
   82 |                 snprintf(log_msg, PATH_MAX - 1, &quot;Could not open metatile %s. Reason: %s\n&quot;, path, strerror(errno));
      |                                                                          ^~                 ~~~~
In function &#x27;snprintf&#x27;,
    inlined from &#x27;file_tile_read&#x27; at /build/source/src/store_file.c:82:3:
/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h:68:10: note: &#x27;__builtin___snprintf_chk&#x27; output 36 or more bytes (assuming 4131) into a destination of size 4095
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
[ 33%] Building C object src/CMakeFiles/render_expired.dir/store_file_utils.c.o</pre>

gplates
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/w5q9xah926s4ipz0j8v6ll9b81jny7rr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/w5q9xah926s4ipz0j8v6ll9b81jny7rr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  src/CMakeLists.txt:203 (find_package)

-- Configuring incomplete, errors occurred!</pre>

mrtrix
<pre>Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/pm76a56s9xz8l836gj03gnpmkbzha5l7-source
source root is source
Running phase: patchPhase
patching script interpreter paths in ./build ./configure ./run_tests
./build: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python&quot;
./configure: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python&quot;</pre>

python313Packages.cartopy
<pre>copying lib/cartopy/tests/mpl/baseline_images/mpl/test_ticks/yticks_no_transform.png -&gt; build/lib.linux-x86_64-cpython-313/cartopy/tests/mpl/baseline_images/mpl/test_ticks
creating build/lib.linux-x86_64-cpython-313/cartopy/tests/mpl/baseline_images/mpl/test_web_services
copying lib/cartopy/tests/mpl/baseline_images/mpl/test_web_services/wms.png -&gt; build/lib.linux-x86_64-cpython-313/cartopy/tests/mpl/baseline_images/mpl/test_web_services
copying lib/cartopy/tests/mpl/baseline_images/mpl/test_web_services/wmts.png -&gt; build/lib.linux-x86_64-cpython-313/cartopy/tests/mpl/baseline_images/mpl/test_web_services
copying lib/cartopy/io/srtm.npz -&gt; build/lib.linux-x86_64-cpython-313/cartopy/io
creating build/lib.linux-x86_64-cpython-313/cartopy/data
copying lib/cartopy/data/LICENSE -&gt; build/lib.linux-x86_64-cpython-313/cartopy/data
creating build/lib.linux-x86_64-cpython-313/cartopy/data/netcdf
copying lib/cartopy/data/netcdf/HadISST1_SST_update.README.txt -&gt; build/lib.linux-x86_64-cpython-313/cartopy/data/netcdf
copying lib/cartopy/data/netcdf/HadISST1_SST_update.nc -&gt; build/lib.linux-x86_64-cpython-313/cartopy/data/netcdf
creating build/lib.linux-x86_64-cpython-313/cartopy/data/raster/sample
copying lib/cartopy/data/raster/sample/Miriam.A2012270.2050.2km.README.txt -&gt; build/lib.linux-x86_64-cpython-313/cartopy/data/raster/sample
copying lib/cartopy/data/raster/sample/Miriam.A2012270.2050.2km.jpg -&gt; build/lib.linux-x86_64-cpython-313/cartopy/data/raster/sample
creating build/lib.linux-x86_64-cpython-313/cartopy/data/raster/natural_earth
copying lib/cartopy/data/raster/natural_earth/50-natural-earth-1-downsampled.png -&gt; build/lib.linux-x86_64-cpython-313/cartopy/data/raster/natural_earth
copying lib/cartopy/data/raster/natural_earth/images.json -&gt; build/lib.linux-x86_64-cpython-313/cartopy/data/raster/natural_earth
running build_ext
building &#x27;cartopy.trace&#x27; extension
creating build/temp.linux-x86_64-cpython-313/lib/cartopy
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/ycgz1cgzpfl6nn795wcn3a91z5pbq1ny-python3.13-numpy-2.4.4/lib/python3.13/site-packages/numpy/_core/include -I/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/include/python3.13 -c lib/cartopy/trace.cpp -o build/temp.linux-x86_64-cpython-313/lib/cartopy/trace.o</pre>

python313Packages.folium
<pre>stripping (with command strip and flags -S -p) in  /nix/store/apg50lcpcak0gjbc11rz9jzk6xw11rb7-python3.13-folium-0.20.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/9096apyfrk00mybnkzk3ca25f387n7xm-python3.13-folium-0.20.0-dist
checking for references to /build/ in /nix/store/9096apyfrk00mybnkzk3ca25f387n7xm-python3.13-folium-0.20.0-dist...
patching script interpreter paths in /nix/store/9096apyfrk00mybnkzk3ca25f387n7xm-python3.13-folium-0.20.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: folium
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/snapshots/test_snapshots.py --ignore-glob=tests/selenium -k not\ \(test_json_request\)\ and\ not\ \(test__repr_png_is_bytes\)\ and\ not\ \(test_valid_png_size\)\ and\ not\ \(test_valid_png\)\ and\ not\ \(test_timedynamic_geo_json\)
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml</pre>

python313Packages.opensfm
<pre>/build/source/opensfm/src/third_party/vlfeat/vl/mathop.c:570:22: warning: comparison of integer expressions of different signedness: ‘vl_uindex’ {aka ‘long long unsigned int’} and ‘vl_size’ {aka ‘long long int’} [-Wsign-compare]
  570 |     for (yi = 0 ; yi &lt; numDataY ; ++ yi) {
      |                      ^
/build/source/opensfm/src/third_party/vlfeat/vl/mathop.c:571:24: warning: comparison of integer expressions of different signedness: ‘vl_uindex’ {aka ‘long long unsigned int’} and ‘vl_size’ {aka ‘long long int’} [-Wsign-compare]
  571 |       for (xi = 0 ; xi &lt; numDataX ; ++ xi) {
      |                        ^
/build/source/opensfm/src/third_party/vlfeat/vl/mathop.c:581:22: warning: comparison of integer expressions of different signedness: ‘vl_uindex’ {aka ‘long long unsigned int’} and ‘vl_size’ {aka ‘long long int’} [-Wsign-compare]
  581 |     for (yi = 0 ; yi &lt; numDataX ; ++ yi) {
      |                      ^
In file included from /build/source/opensfm/src/third_party/vlfeat/vl/mathop.c:277:
/build/source/opensfm/src/third_party/vlfeat/vl/mathop.c: In function ‘vl_eval_vector_comparison_on_all_pairs_d’:
/build/source/opensfm/src/third_party/vlfeat/vl/mathop.c:570:22: warning: comparison of integer expressions of different signedness: ‘vl_uindex’ {aka ‘long long unsigned int’} and ‘vl_size’ {aka ‘long long int’} [-Wsign-compare]
  570 |     for (yi = 0 ; yi &lt; numDataY ; ++ yi) {
      |                      ^
/build/source/opensfm/src/third_party/vlfeat/vl/mathop.c:571:24: warning: comparison of integer expressions of different signedness: ‘vl_uindex’ {aka ‘long long unsigned int’} and ‘vl_size’ {aka ‘long long int’} [-Wsign-compare]
  571 |       for (xi = 0 ; xi &lt; numDataX ; ++ xi) {
      |                        ^
/build/source/opensfm/src/third_party/vlfeat/vl/mathop.c:581:22: warning: comparison of integer expressions of different signedness: ‘vl_uindex’ {aka ‘long long unsigned int’} and ‘vl_size’ {aka ‘long long int’} [-Wsign-compare]
  581 |     for (yi = 0 ; yi &lt; numDataX ; ++ yi) {
      |                      ^</pre>

python314Packages.cartopy
<pre>copying lib/cartopy/tests/mpl/baseline_images/mpl/test_ticks/yticks_no_transform.png -&gt; build/lib.linux-x86_64-cpython-314/cartopy/tests/mpl/baseline_images/mpl/test_ticks
creating build/lib.linux-x86_64-cpython-314/cartopy/tests/mpl/baseline_images/mpl/test_web_services
copying lib/cartopy/tests/mpl/baseline_images/mpl/test_web_services/wms.png -&gt; build/lib.linux-x86_64-cpython-314/cartopy/tests/mpl/baseline_images/mpl/test_web_services
copying lib/cartopy/tests/mpl/baseline_images/mpl/test_web_services/wmts.png -&gt; build/lib.linux-x86_64-cpython-314/cartopy/tests/mpl/baseline_images/mpl/test_web_services
copying lib/cartopy/io/srtm.npz -&gt; build/lib.linux-x86_64-cpython-314/cartopy/io
creating build/lib.linux-x86_64-cpython-314/cartopy/data
copying lib/cartopy/data/LICENSE -&gt; build/lib.linux-x86_64-cpython-314/cartopy/data
creating build/lib.linux-x86_64-cpython-314/cartopy/data/netcdf
copying lib/cartopy/data/netcdf/HadISST1_SST_update.README.txt -&gt; build/lib.linux-x86_64-cpython-314/cartopy/data/netcdf
copying lib/cartopy/data/netcdf/HadISST1_SST_update.nc -&gt; build/lib.linux-x86_64-cpython-314/cartopy/data/netcdf
creating build/lib.linux-x86_64-cpython-314/cartopy/data/raster/sample
copying lib/cartopy/data/raster/sample/Miriam.A2012270.2050.2km.README.txt -&gt; build/lib.linux-x86_64-cpython-314/cartopy/data/raster/sample
copying lib/cartopy/data/raster/sample/Miriam.A2012270.2050.2km.jpg -&gt; build/lib.linux-x86_64-cpython-314/cartopy/data/raster/sample
creating build/lib.linux-x86_64-cpython-314/cartopy/data/raster/natural_earth
copying lib/cartopy/data/raster/natural_earth/50-natural-earth-1-downsampled.png -&gt; build/lib.linux-x86_64-cpython-314/cartopy/data/raster/natural_earth
copying lib/cartopy/data/raster/natural_earth/images.json -&gt; build/lib.linux-x86_64-cpython-314/cartopy/data/raster/natural_earth
running build_ext
building &#x27;cartopy.trace&#x27; extension
creating build/temp.linux-x86_64-cpython-314/lib/cartopy
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/ijmfhi7qnmxan2z6mjqf6gi1ahhy26p4-python3.14-numpy-2.4.4/lib/python3.14/site-packages/numpy/_core/include -I/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/include/python3.14 -c lib/cartopy/trace.cpp -o build/temp.linux-x86_64-cpython-314/lib/cartopy/trace.o</pre>

python314Packages.folium
<pre>/nix/store/gkyk3773ixcyn6bcvrzii533xdsgv9l5-python3.14-geopandas-1.1.3/lib/python3.14/site-packages/geopandas/geoseries.py:1156: in set_crs
    crs = CRS.from_user_input(crs)
          ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/0nm2zlg8yw39d11856n148x4rs1xnjbq-python3.14-pyproj-3.7.2/lib/python3.14/site-packages/pyproj/crs/crs.py:503: in from_user_input
    return cls(value, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^
/nix/store/0nm2zlg8yw39d11856n148x4rs1xnjbq-python3.14-pyproj-3.7.2/lib/python3.14/site-packages/pyproj/crs/crs.py:350: in __init__
    self._local.crs = _CRS(self.srs)
                      ^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

&gt;   ???
E   pyproj.exceptions.CRSError: Invalid projection: epsg: 4326: (Internal Proj Error: proj_create: unrecognized format / unknown name)

pyproj/_crs.pyx:2364: CRSError
=========================== short test summary info ============================
FAILED tests/test_folium.py::TestFolium::test_choropleth_geopandas_numeric - pyproj.exceptions.CRSError: Invalid projection: epsg: 4326: (Internal Proj ...
FAILED tests/test_folium.py::TestFolium::test_choropleth_geopandas_mixed - pyproj.exceptions.CRSError: Invalid projection: epsg: 4326: (Internal Proj ...
FAILED tests/test_folium.py::TestFolium::test_choropleth_geopandas_str - pyproj.exceptions.CRSError: Invalid projection: epsg: 4326: (Internal Proj ...
================= 3 failed, 210 passed, 5 deselected in 8.12s ==================</pre>

python314Packages.opensfm
<pre>

CMake Warning:
  Ignoring extra path from command line:

   &quot;.&quot;

-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done</pre>

python314Packages.vtk
<pre>Sourcing python-recompile-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/kp708rl5ygn75s6w1sy53jh5jyv4i3i9-VTK-9.5.2.tar.gz
source root is VTK-9.5.2
setting SOURCE_DATE_EPOCH to timestamp 1758139347 of file &quot;VTK-9.5.2/vtkLogo.ico&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/share/doc/VTK -DCMAKE_INSTALL_INFODIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2/lib -DCMAKE_STRIP=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fivkczyvan93wvvvhxh48jlxqyswisay-vtk-9.5.2 -DCMAKE_INSTALL_RPATH_USE_LINK_PATH:BOOL=TRUE -DCMAKE_MODULE_PATH:STRING=/nix/store/gfm14p19nbdhgd6kh4wgn4d9xv1g9asb-openvdb-12.1.0-dev/lib/cmake/OpenVDB -DCMAKE_INSTALL_BINDIR:STRING=bin -DCMAKE_INSTALL_LIBDIR:STRING=lib -DCMAKE_INSTALL_INCLUDEDIR:STRING=include -DVTK_DISPATCH_SOA_ARRAYS:BOOL=TRUE -DVTK_ENABLE_CATALYST:BOOL=TRUE -DVTK_WRAP_SERIALIZATION:BOOL=TRUE -DVTK_BUILD_ALL_MODULES:BOOL=TRUE -DVTK_VERSIONED_INSTALL:BOOL=FALSE -DVTK_SMP_ENABLE_OPENMP:BOOL=TRUE -DVTK_SMP_IMPLEMENTATION_TYPE:STRING=TBB -DVTK_USE_EXTERNAL:BOOL=TRUE -DVTK_MODULE_USE_EXTERNAL_VTK_fast_float:BOOL=FALSE -DVTK_MODULE_USE_EXTERNAL_VTK_pegtl:BOOL=FALSE -DVTK_MODULE_USE_EXTERNAL_VTK_ioss:BOOL=FALSE -DVTK_MODULE_USE_EXTERNAL_VTK_token:BOOL=FALSE -DVTK_MODULE_USE_EXTERNAL_VTK_fmt:BOOL=FALSE -DVTK_MODULE_USE_EXTERNAL_VTK_scn:BOOL=FALSE -DVTK_MODULE_USE_EXTERNAL_VTK_gl2ps:BOOL=TRUE -DVTK_MODULE_ENABLE_VTK_RenderingRayTracing:STRING=NO -DVTK_MODULE_ENABLE_VTK_RenderingOpenXR:STRING=NO -DVTK_MODULE_ENABLE_VTK_RenderingOpenVR:STRING=NO -DVTK_MODULE_ENABLE_VTK_RenderingAnari:STRING=NO -DVTK_GROUP_ENABLE_Qt:STRING=NO -DVTK_QT_VERSION:STRING=Auto -DVTK_USE_TK:BOOL=TRUE -DVTK_GROUP_ENABLE_Tk:STRING=YES -DVTK_WRAP_PYTHON:BOOL=TRUE -DVTK_BUILD_PYI_FILES:BOOL=TRUE -DVTK_PYTHON_VERSION:STRING=3 -DVTK_USE_MPI:BOOL=FALSE -DVTK_GROUP_ENABLE_MPI:STRING=NO
-- The C compiler identification is GNU 15.2.0</pre>

vtk-full
<pre>copying path &#x27;/nix/store/19435jjgx1x67qmrbvrpzslndfqzj8kb-viskores-1.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/y85knw3z72iqlm47717h8fk8w2g2a13p-python3.13-catalyst-2.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8q28zlfxppvzcsx4n118lmda00vn98av-python3.13-adios2-2.11.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/asd7hkzhrpcv39vkj2wlhdsj5b4fw9gg-python3.13-vtk-9.5.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/w5wnxq8mfialcir5a1jmszaz9yhx5ddd-hdf5-mpi-1.14.6&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/qf9355mq4iixg6in665f2kxjy8bvixh5-catalyst-2.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/6c2d8bmy96vprzls0h76xl2srdnlsxkk-hdf5-mpi-1.14.6-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/c15dhbpqr18j7gxramx7yi858j62iyf4-netcdf-mpi-4.9.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bysghjv0w4ilpkmry9nvckfc74fr9vpn-cgns-4.5.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hi4gx8vp1fwicvjp6mqgn4x6yw6p8wwa-hdf5-mpi-1.14.6-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/h7d8nplrzcqik6b8a43i3p43adpk0777-adios2-2.11.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
Sourcing python-recompile-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/kp708rl5ygn75s6w1sy53jh5jyv4i3i9-VTK-9.5.2.tar.gz
source root is VTK-9.5.2</pre>

vtk_9_6
<pre>  Manually specifying `VTK_PYTHON_VERSION` is deprecated as only Python3 is
  supported.
Call Stack (most recent call first):
  CMakeLists.txt:108 (include)

-- Performing Test VTK_REQUIRE_LARGE_FILE_SUPPORT
-- Performing Test VTK_REQUIRE_LARGE_FILE_SUPPORT - Success
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Looking for strtod_l
-- Looking for strtod_l - not found
-- Found nlohmann_json: /nix/store/3w0p0b67jnln76lnizn5b96r1998k61p-nlohmann_json-3.12.0/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found version &quot;3.12.0&quot;)
-- Looking for C++ include cxxabi.h
-- Looking for C++ include cxxabi.h - found
-- Looking for abi::__cxa_demangle</pre>
