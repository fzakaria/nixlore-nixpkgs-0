From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gdal: 3.11.4 -> 3.12.0
Date: Mon, 15 Dec 2025 20:19:10 +0000
Message-ID: <462971.c3657425649@nixpkgs.nixlore.dev>
In-Reply-To: <462971@nixpkgs.nixlore.dev>
References: <462971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462971#issuecomment-3657425649
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462971`
Commit: `85e73c9580d04106396af1bd19ac3708803c8527`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- umap
- umap.dist

  :white_check_mark: 298 packages built:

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
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- itk (itk_5)
- itk_5_2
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
- openorienteering-mapper
- osmscout-server
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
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
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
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
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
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
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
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
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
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

apacheHttpdPackages.mod_tile
<pre>21/25 Test #19: status_and_dirty_webp ............   Passed    3.70 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.01 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.13 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.04 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.10 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 268.63 sec

The following tests FAILED:
	  6 - render_expired (Timeout)
	  7 - render_list (Timeout)
	  8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

postgresql15Packages.postgis
<pre> raster/test/regress/rt_intersection_fractions .. ok in 714 ms
 before-uninstall-script ./regress/hooks/hook-before-uninstall.sql .. ok
 uninstall .. ok (5355)

Run tests: 348
Failed: 1
2025-12-15 15:52:08.665 UTC [11070] LOG:  checkpoint complete: wrote 1520 buffers (9.3%); 0 WAL file(s) added, 0 removed, 14 recycled; write=116.792 s, sync=0.038 s, total=117.108 s; sync files=25, longest=0.011 s, average=0.002 s; distance=240109 kB, estimate=243822 kB
2025-12-15 15:52:08.665 UTC [11070] LOG:  checkpoint starting: immediate force wait
2025-12-15 15:52:08.735 UTC [11070] LOG:  checkpoint complete: wrote 25 buffers (0.2%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.021 s, sync=0.008 s, total=0.070 s; sync files=3, longest=0.005 s, average=0.003 s; distance=6079 kB, estimate=220047 kB
make: *** [regress/runtest.mk:25: check-regress] Error 1
stopping postgresql
waiting for server to shut down...2025-12-15 15:52:10.546 UTC [11069] LOG:  received fast shutdown request
.2025-12-15 15:52:10.562 UTC [11069] LOG:  aborting any active transactions
2025-12-15 15:52:10.569 UTC [11069] LOG:  background worker "logical replication launcher" (PID 11075) exited with exit code 1
2025-12-15 15:52:10.574 UTC [11070] LOG:  shutting down
2025-12-15 15:52:10.581 UTC [11070] LOG:  checkpoint starting: shutdown immediate
2025-12-15 15:52:10.643 UTC [11070] LOG:  checkpoint complete: wrote 1 buffers (0.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.026 s, sync=0.002 s, total=0.070 s; sync files=1, longest=0.002 s, average=0.002 s; distance=0 kB, estimate=198043 kB
2025-12-15 15:52:10.662 UTC [11069] LOG:  database system is shut down
 done
server stopped</pre>

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/io/test_phonopy.py:243: Phonopy not present
SKIPPED [1] tests/command_line/test_bader_caller.py:23: bader executable not present
SKIPPED [1] tests/command_line/test_bader_caller.py:66: bader executable not present
SKIPPED [1] tests/command_line/test_bader_caller.py:84: bader executable not present
SKIPPED [1] tests/command_line/test_bader_caller.py:119: bader executable not present
SKIPPED [1] tests/command_line/test_bader_caller.py:136: bader executable not present
SKIPPED [1] tests/command_line/test_critic2_caller.py:25: critic2 executable not present
SKIPPED [1] tests/command_line/test_critic2_caller.py:61: critic2 executable not present
SKIPPED [1] tests/command_line/test_enumlib_caller.py:24: enumlib not present.
SKIPPED [1] tests/command_line/test_enumlib_caller.py:80: enumlib not present.
SKIPPED [1] tests/command_line/test_enumlib_caller.py:92: enumlib not present.
SKIPPED [1] tests/command_line/test_enumlib_caller.py:122: enumlib not present.
SKIPPED [1] tests/command_line/test_mcsqs_caller.py:28: mcsqs executable not present
SKIPPED [1] tests/command_line/test_mcsqs_caller.py:51: mcsqs executable not present
SKIPPED [1] tests/command_line/test_mcsqs_caller.py:59: mcsqs executable not present
SKIPPED [1] tests/analysis/test_bond_dissociation.py:533: could not import 'openbabel': No module named 'openbabel'
SKIPPED [1] tests/analysis/test_bond_dissociation.py:538: could not import 'openbabel': No module named 'openbabel'
1 failed, 3005 passed, 214 skipped, 450864 warnings in 1089.47s (0:18:09)</pre>
