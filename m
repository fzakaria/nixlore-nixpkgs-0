From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.8.1 -> 9.9.0
Date: Tue, 15 Sep 2026 22:23:42 +0000
Message-ID: <563627.c5688905734@nixpkgs.nixlore.dev>
In-Reply-To: <563627@nixpkgs.nixlore.dev>
References: <563627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563627#issuecomment-5688905734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563627`
Commit: `6077db4119d46032b6451e45de4f7eb534bcac4c`

---
### `x86_64-linux`

  :x: 138 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- brlcad
- cai
- cloudcompare
- entwine
- fittrackee
- froide
- froide-govplan
- gdal (python314Packages.gdal)
- gmt
- gplates
- grass
- haskellPackages.hgdal
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- mysql-workbench
- netboxPlugins.netbox-documents
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.mapping
- openorienteering-mapper
- ossim
- otb
- overturemaps
- pandera
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- py3dtiles
- pyspread
- python313Packages.alphashape
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.basemap
- python313Packages.bsuite
- python313Packages.cartopy
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.drf-extra-fields
- python313Packages.earth2studio
- python313Packages.fiona
- python313Packages.folium
- python313Packages.gdal
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-rust-core
- python313Packages.geoarrow-rust-io
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.labelbox
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.opensfm
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.py3dtiles
- python313Packages.pygmt
- python313Packages.pygrib
- python313Packages.pyogrio
- python313Packages.pyotb
- python313Packages.pyproj
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.shimmy
- python313Packages.streamlit-folium
- python313Packages.vmas
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.basemap
- python314Packages.bsuite
- python314Packages.cartopy
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap5
- python314Packages.drf-extra-fields
- python314Packages.earth2studio
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-rust-core
- python314Packages.geoarrow-rust-io
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.labelbox
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.opensfm
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.py3dtiles
- python314Packages.pygmt
- python314Packages.pygrib
- python314Packages.pyogrio
- python314Packages.pyotb
- python314Packages.pyproj
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.streamlit-folium
- python314Packages.wktutils
- pytrainer
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- umap
- vpv
- vtk_9_6

  :white_check_mark: 101 packages built:

- ants
- appcsxcad
- bambuddy
- c3d
- csxcad
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- freecad
- gdalMinimal
- gdcm
- gnudatalanguage
- howdy
- itk (itk_5)
- itk_5_2
- libgeotiff
- liblas
- librasterlite2
- libspatialite
- linux-enable-ir-emitter
- mirtk
- mrtrix
- nominatim
- octavePackages.dicom
- octavePackages.octproj
- openems
- optiland
- osm2pgsql
- osmscout-server
- paraview
- parmmg
- pcl
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresql17Packages.postgis
- postgresqlPackages.postgis (postgresql18Packages.postgis)
- postgresql19Packages.postgis
- proj
- python313Packages.dicom2nifti
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.ngff-zarr
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.pykrige
- python313Packages.pyradiomics
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.simpleitk
- python313Packages.torchio
- python313Packages.vtk
- python314Packages.dicom2nifti
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ngff-zarr
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.pykrige
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.torchio
- python314Packages.vtk
- qcsxcad
- rtabmap
- simpleitk
- spatialite-gui
- spatialite-tools
- valhalla
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- xastir
- xygrib

---

Error logs: `x86_64-linux`

gdal
<pre>  -                         &#x27;/y&#x27;,
  -                     ],
  -                     &#x27;full_name&#x27;: &#x27;/y&#x27;,
  -                     &#x27;unit&#x27;: &#x27;m&#x27;,
  -                 },
  -             },
  -             &#x27;name&#x27;: &#x27;y&#x27;,
  -             &#x27;size&#x27;: 20,
  -             &#x27;type&#x27;: &#x27;HORIZONTAL_Y&#x27;,
  -         },
  -     ],
  -     &#x27;driver&#x27;: &#x27;netCDF&#x27;,
  -     &#x27;name&#x27;: &#x27;/&#x27;,
        &#x27;structural_info&#x27;: {
            &#x27;NC_FORMAT&#x27;: &#x27;CLASSIC&#x27;,
        },
  -     &#x27;type&#x27;: &#x27;group&#x27;,
    }
= 1 failed, 20761 passed, 1904 skipped, 41 deselected, 5 xfailed, 4 warnings in 1558.06s (0:25:58) =
100 - done.</pre>

ossim
<pre>

-- OSSIM_REVISION                  = &quot;2.12.0&quot;
-- FREETYPE_LIBRARY                = /nix/store/85v143gw8jcqjg04gxb38c4han2z7myb-freetype-2.14.3/lib/libfreetype.so
-- FREETYPE_INCLUDE                = /nix/store/xa5glgq2k665cnhn8qmslcfq4rw71ja8-freetype-2.14.3-dev/include/freetype2
-- GEOTIFF_LIBRARY                 = /nix/store/p63y9i532kbcgg32gjfwf79xaxm2bycw-libgeotiff-1.7.4/lib/libgeotiff.so
-- GEOTIFF_INCLUDE                 = /nix/store/qki7d75ljaq1hgd07dzpphbr50g2yndl-libgeotiff-1.7.4-dev/include
-- GEOTRANS_LIBRARY                =
-- GEOTRANS_INCLUDE                =
-- GEOS_C_LIBRARY                  = /nix/store/pbfdikyvv5adcdpls0d6p7dwhg057i4y-geos-3.14.1/lib/libgeos_c.so
-- GEOS_INCLUDE                    = /nix/store/pbfdikyvv5adcdpls0d6p7dwhg057i4y-geos-3.14.1/include
-- JPEG_LIBRARY                    = /nix/store/wfg9zbfa46hjr2qa7zb8yc7909si2w5l-libjpeg-turbo-3.1.4.1/lib/libjpeg.so
-- JPEG_INCLUDE                    = /nix/store/yl2lwwx4p4bbv99b9vb03s60qk05fh7i-libjpeg-turbo-3.1.4.1-dev/include
-- OSSIM DEPENDENT LIBRARIES       = /nix/store/pbfdikyvv5adcdpls0d6p7dwhg057i4y-geos-3.14.1/lib/libgeos_c.so;/nix/store/wfg9zbfa46hjr2qa7zb8yc7909si2w5l-libjpeg-turbo-3.1.4.1/lib/libjpeg.so;/nix/store/j6a4iqpw44kzy6a2fa2hbrfrxzhvwd21-jsoncpp-1.9.8/lib/libjsoncpp.so;/nix/store/lw86vj9kfwgvlivg3p8qg2nibpmhmsl9-zlib-1.3.2/lib/libz.so;/nix/store/alw189csp6spfiw5np500xmfqsw67l0k-libtiff-4.7.2/lib/libtiff.so;/nix/store/s21axjr25zw6x9g6ripn7kamgbvw0y69-curl-8.22.0/lib/libcurl.so;/nix/store/7a0nx1a0rdc5s07vxrsdhplqnzncl5z9-sqlite-3.53.3/lib/libsqlite3.so;/nix/store/ipjz3mp0ch3335m16k28mnvkh2nb0r97-proj-9.9.0/lib/libproj.so;/nix/store/p63y9i532kbcgg32gjfwf79xaxm2bycw-libgeotiff-1.7.4/lib/libgeotiff.so;/nix/store/lm3pknxi0ipypy3lxh1wmm8wvvavdwrn-glibc-2.42-84/lib/libdl.so;/nix/store/85v143gw8jcqjg04gxb38c4han2z7myb-freetype-2.14.3/lib/libfreetype.so
-- OSSIM_HAS_HDF5                  = 0
################## end of OSSIM core library setup #########################

-- HDF5 components are being excluded from the build.
../include/ossim/ossimConfig.h;../include/ossim/ossimVersion.h
-- Configuring incomplete, errors occurred!</pre>

python313Packages.pyproj
<pre>test/test_transformer.py::test_transformer_group__unavailable
test/test_transformer.py::test_transformer_group__network_disabled
  /nix/store/w9871zyjk78igdjchk9ii13lp2fc4xkk-python3.13-pyproj-3.7.2/lib/python3.13/site-packages/pyproj/transformer.py:207: UserWarning: Best transformation is not available due to missing Grid(short_name=us_noaa_alaska.tif, full_name=, package_name=, url=https://cdn.proj.org/us_noaa_alaska.tif, direct_download=True, open_license=True, available=False)
    super().__init__(

test/test_transformer.py::test_transformer_group__get_transform_crs
  /nix/store/w9871zyjk78igdjchk9ii13lp2fc4xkk-python3.13-pyproj-3.7.2/lib/python3.13/site-packages/pyproj/transformer.py:207: UserWarning: Best transformation is not available due to missing Grid(short_name=nl_nsgi_rdtrans2018.tif, full_name=, package_name=, url=https://cdn.proj.org/nl_nsgi_rdtrans2018.tif, direct_download=True, open_license=True, available=False)
    super().__init__(

test/test_transformer.py::test_transformer_group_allow_superseded_filter
  /nix/store/w9871zyjk78igdjchk9ii13lp2fc4xkk-python3.13-pyproj-3.7.2/lib/python3.13/site-packages/pyproj/transformer.py:207: UserWarning: Best transformation is not available due to missing Grid(short_name=au_icsm_National_84_02_07_01.tif, full_name=, package_name=, url=https://cdn.proj.org/au_icsm_National_84_02_07_01.tif, direct_download=True, open_license=True, available=False)
    super().__init__(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_transformer.py::test_transformer_allow_ballpark_filter - Failed: DID NOT RAISE ProjError
FAILED test/test_transformer.py::test_transformer_authority_filter - AssertionError: assert &#x27;unavailable ...ans is called&#x27; == &#x27;Ballpark geo... 8...
FAILED test/test_transformer.py::test_transformer_group_allow_ballpark_filter - assert not [&lt;Concatenated Operation Transformer: noop&gt;\nDescription: Invers...
FAILED test/test_transformer.py::test_transformer_group_authority_filter - assert 2 == 1
==== 4 failed, 938 passed, 1 skipped, 26 deselected, 11 warnings in 23.22s =====</pre>

python314Packages.pyproj
<pre>test/test_transformer.py::test_transformer_group__unavailable
test/test_transformer.py::test_transformer_group__network_disabled
  /nix/store/ikrn9gpm4kbr6chgybfcsv2f5xiny233-python3.14-pyproj-3.7.2/lib/python3.14/site-packages/pyproj/transformer.py:207: UserWarning: Best transformation is not available due to missing Grid(short_name=us_noaa_alaska.tif, full_name=, package_name=, url=https://cdn.proj.org/us_noaa_alaska.tif, direct_download=True, open_license=True, available=False)
    super().__init__(

test/test_transformer.py::test_transformer_group__get_transform_crs
  /nix/store/ikrn9gpm4kbr6chgybfcsv2f5xiny233-python3.14-pyproj-3.7.2/lib/python3.14/site-packages/pyproj/transformer.py:207: UserWarning: Best transformation is not available due to missing Grid(short_name=nl_nsgi_rdtrans2018.tif, full_name=, package_name=, url=https://cdn.proj.org/nl_nsgi_rdtrans2018.tif, direct_download=True, open_license=True, available=False)
    super().__init__(

test/test_transformer.py::test_transformer_group_allow_superseded_filter
  /nix/store/ikrn9gpm4kbr6chgybfcsv2f5xiny233-python3.14-pyproj-3.7.2/lib/python3.14/site-packages/pyproj/transformer.py:207: UserWarning: Best transformation is not available due to missing Grid(short_name=au_icsm_National_84_02_07_01.tif, full_name=, package_name=, url=https://cdn.proj.org/au_icsm_National_84_02_07_01.tif, direct_download=True, open_license=True, available=False)
    super().__init__(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_transformer.py::test_transformer_allow_ballpark_filter - Failed: DID NOT RAISE ProjError
FAILED test/test_transformer.py::test_transformer_authority_filter - AssertionError: assert &#x27;unavailable ...ans is called&#x27; == &#x27;Ballpark geo... 8...
FAILED test/test_transformer.py::test_transformer_group_allow_ballpark_filter - assert not [&lt;Concatenated Operation Transformer: noop&gt;\nDescription: Invers...
FAILED test/test_transformer.py::test_transformer_group_authority_filter - assert 2 == 1
==== 4 failed, 938 passed, 1 skipped, 26 deselected, 11 warnings in 23.31s =====</pre>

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
  /nix/store/0rzgb43qcnxf755ksa3i80ms95978pkj-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
