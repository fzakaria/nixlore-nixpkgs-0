From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: move libhdf4.settings to dev output
Date: Fri, 08 May 2026 06:26:48 +0000
Message-ID: <517513.c4404031982@nixpkgs.nixlore.dev>
In-Reply-To: <517513@nixpkgs.nixlore.dev>
References: <517513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517513#issuecomment-4404031982
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517513`
Commit: [`a0761bdacbee52b5935e7d075635ebd7e1e38815`](https://github.com/NixOS/nixpkgs/commit/a0761bdacbee52b5935e7d075635ebd7e1e38815) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0761bdacbee52b5935e7d075635ebd7e1e38815..pull/517513/head))
Merge: [`4261d728201599a72a9468bcf008b42e6b9780a1`](https://github.com/NixOS/nixpkgs/commit/4261d728201599a72a9468bcf008b42e6b9780a1)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/25536320142

---
### `x86_64-linux`

  :x: 199 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- entwine
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gmt
- gplates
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
- osmscout-server
- otb
- overturemaps
- overturemaps.dist
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
- pyspread
- pyspread.dist
- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.fiona
- python313Packages.fiona.dist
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
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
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
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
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
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.fiona
- python314Packages.fiona.dist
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
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qgis-ltr.man
- qgis.man
- qmapshack
- saga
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

  :white_check_mark: 5 packages built:

- gnudatalanguage
- h5utils
- hdf4
- hdf4.bin
- hdf4.dev

---

Error logs: `x86_64-linux`

gdal
<pre>self = &lt;osgeo.gdal.Algorithm; proxy of &lt;Swig Object of type &#x27;GDALAlgorithmHS *&#x27; at 0x7fffa0c41f30&gt; &gt;
args = ()

    def Run(self, *args):
        r&quot;&quot;&quot;Run(Algorithm self, GDALProgressFunc callback=0, void * callback_data=None) -&gt; bool&quot;&quot;&quot;

        self.has_run = True

&gt;       return _gdal.Algorithm_Run(self, *args)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: tile: Spawning child gdal process &#x27;--num-threads 1 --min-x 0 --max-x 7 --min-y 0 --max-y 1 --webviewer none --forked --output /build/pytest-of-nixbld/pytest-0/test_gdalalg_raster_tile_fork_1/subdir --max-zoom 3&#x27; failed
E       May be caused by: Fork failed

/nix/store/gzb7fm8x2v9y0dj3i0rikxpk3jzbjxan-gdal-3.12.4/lib/python3.13/site-packages/osgeo/gdal.py:11952: RuntimeError
=========================== short test summary info ============================
FAILED utilities/test_gdalalg_raster_tile.py::test_gdalalg_raster_tile_fork_forced - RuntimeError: tile: Spawning child gdal process &#x27;--num-threads 1 --min-x 0 --max-x 7 --min-y 0 --max-y 1 --webviewer none --forked --output /build/pytest-of-nixbld/pytest-0/test_gdalalg_raster_tile_fork_1/subdir --max-zoom 3&#x27; failed
May be caused by: Fork failed
= 1 failed, 19182 passed, 1803 skipped, 39 deselected, 5 xfailed in 1298.93s (0:21:38) =
100 - done.</pre>

python314Packages.gdal
<pre>self = &lt;osgeo.gdal.Algorithm; proxy of &lt;Swig Object of type &#x27;GDALAlgorithmHS *&#x27; at 0x7fff57cb28f0&gt; &gt;
args = ()

    def Run(self, *args):
        r&quot;&quot;&quot;Run(Algorithm self, GDALProgressFunc callback=0, void * callback_data=None) -&gt; bool&quot;&quot;&quot;

        self.has_run = True

&gt;       return _gdal.Algorithm_Run(self, *args)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: tile: Spawning child gdal process &#x27;--num-threads 1 --min-x 0 --max-x 7 --min-y 0 --max-y 1 --webviewer none --forked --output /build/pytest-of-nixbld/pytest-0/test_gdalalg_raster_tile_fork_1/subdir --max-zoom 3&#x27; failed
E       May be caused by: Fork failed

/nix/store/rdzgjbpv0ih50pl5h38jkmbb0vd4d1gl-gdal-3.12.4/lib/python3.14/site-packages/osgeo/gdal.py:11952: RuntimeError
=========================== short test summary info ============================
FAILED utilities/test_gdalalg_raster_tile.py::test_gdalalg_raster_tile_fork_forced - RuntimeError: tile: Spawning child gdal process &#x27;--num-threads 1 --min-x 0 --max-x 7 --min-y 0 --max-y 1 --webviewer none --forked --output /build/pytest-of-nixbld/pytest-0/test_gdalalg_raster_tile_fork_1/subdir --max-zoom 3&#x27; failed
May be caused by: Fork failed
= 1 failed, 19182 passed, 1803 skipped, 39 deselected, 5 xfailed in 1574.73s (0:26:14) =
100 - done.</pre>

---
### `aarch64-linux`

  :x: 199 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- entwine
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gmt
- gnudatalanguage
- gplates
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
- osmscout-server
- otb
- overturemaps
- overturemaps.dist
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
- pyspread
- pyspread.dist
- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.fiona
- python313Packages.fiona.dist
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
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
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
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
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
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.fiona
- python314Packages.fiona.dist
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
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qgis-ltr.man
- qgis.man
- qmapshack
- saga
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- umap
- umap.dist
- valhalla
- vpv

  :white_check_mark: 4 packages built:

- h5utils
- hdf4
- hdf4.bin
- hdf4.dev

---

Error logs: `aarch64-linux`

gdal
<pre>self = &lt;osgeo.gdal.Algorithm; proxy of &lt;Swig Object of type &#x27;GDALAlgorithmHS *&#x27; at 0xffff7f706f70&gt; &gt;
args = ()

    def Run(self, *args):
        r&quot;&quot;&quot;Run(Algorithm self, GDALProgressFunc callback=0, void * callback_data=None) -&gt; bool&quot;&quot;&quot;

        self.has_run = True

&gt;       return _gdal.Algorithm_Run(self, *args)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: tile: Spawning child gdal process &#x27;--num-threads 1 --min-x 0 --max-x 7 --min-y 0 --max-y 1 --webviewer none --forked --output /build/pytest-of-nixbld/pytest-0/test_gdalalg_raster_tile_fork_1/subdir --max-zoom 3&#x27; failed
E       May be caused by: Fork failed

/nix/store/h6si5ifkr2h8p8z33a90dr7l7nh4lcjj-gdal-3.12.4/lib/python3.13/site-packages/osgeo/gdal.py:11952: RuntimeError
=========================== short test summary info ============================
FAILED utilities/test_gdalalg_raster_tile.py::test_gdalalg_raster_tile_fork_forced - RuntimeError: tile: Spawning child gdal process &#x27;--num-threads 1 --min-x 0 --max-x 7 --min-y 0 --max-y 1 --webviewer none --forked --output /build/pytest-of-nixbld/pytest-0/test_gdalalg_raster_tile_fork_1/subdir --max-zoom 3&#x27; failed
May be caused by: Fork failed
= 1 failed, 19179 passed, 1805 skipped, 40 deselected, 5 xfailed in 1013.23s (0:16:53) =
100 - done.</pre>

gnudatalanguage
<pre>	192 - test_tag_names.pro (Subprocess aborted)
	193 - test_tiff.pro (Subprocess aborted)
	194 - test_total.pro (Subprocess aborted)
	195 - test_triangulate.pro (Subprocess aborted)
	196 - test_trired.pro (Subprocess aborted)
	197 - test_trisol.pro (Subprocess aborted)
	198 - test_tv.pro (Subprocess aborted)
	199 - test_typename.pro (Subprocess aborted)
	200 - test_voigt.pro (Subprocess aborted)
	201 - test_wavelet.pro (Subprocess aborted)
	202 - test_where.pro (Subprocess aborted)
	203 - test_window_background.pro (Subprocess aborted)
	204 - test_wordexp.pro (Subprocess aborted)
	205 - test_wordexp_null_string.pro (Subprocess aborted)
	206 - test_xdr.pro (Subprocess aborted)
	207 - test_xmlsax.pro (Subprocess aborted)
	208 - test_zeropoly.pro (Subprocess aborted)
	209 - test_write_csv.pro (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

python314Packages.gdal
<pre>self = &lt;osgeo.gdal.Algorithm; proxy of &lt;Swig Object of type &#x27;GDALAlgorithmHS *&#x27; at 0xffff7e724d70&gt; &gt;
args = ()

    def Run(self, *args):
        r&quot;&quot;&quot;Run(Algorithm self, GDALProgressFunc callback=0, void * callback_data=None) -&gt; bool&quot;&quot;&quot;

        self.has_run = True

&gt;       return _gdal.Algorithm_Run(self, *args)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: tile: Spawning child gdal process &#x27;--num-threads 1 --min-x 0 --max-x 7 --min-y 0 --max-y 1 --webviewer none --forked --output /build/pytest-of-nixbld/pytest-0/test_gdalalg_raster_tile_fork_1/subdir --max-zoom 3&#x27; failed
E       May be caused by: Fork failed

/nix/store/d2bg0g7844k6y5j2sbjw6l4c3i0xzf7z-gdal-3.12.4/lib/python3.14/site-packages/osgeo/gdal.py:11952: RuntimeError
=========================== short test summary info ============================
FAILED utilities/test_gdalalg_raster_tile.py::test_gdalalg_raster_tile_fork_forced - RuntimeError: tile: Spawning child gdal process &#x27;--num-threads 1 --min-x 0 --max-x 7 --min-y 0 --max-y 1 --webviewer none --forked --output /build/pytest-of-nixbld/pytest-0/test_gdalalg_raster_tile_fork_1/subdir --max-zoom 3&#x27; failed
May be caused by: Fork failed
= 1 failed, 19179 passed, 1805 skipped, 40 deselected, 5 xfailed in 547.79s (0:09:07) =
100 - done.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 4 packages built:

- h5utils
- hdf4
- hdf4.bin
- hdf4.dev

---
### `aarch64-darwin` (sandbox = true)

  :x: 162 packages failed to build:

- froide-govplan
- froide-govplan.dist
- gdal (python313Packages.gdal)
- gmt
- gnudatalanguage
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- openorienteering-mapper
- overturemaps
- overturemaps.dist
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.fiona
- python313Packages.fiona.dist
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
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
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
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.fiona
- python314Packages.fiona.dist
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
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- qgis
- qgis-ltr
- saga
- survex

  :white_check_mark: 4 packages built:

- h5utils
- hdf4
- hdf4.bin
- hdf4.dev

---

Error logs: `aarch64-darwin`

gdal
<pre>.........................                                                [ 27%]
gcore/bmp_read.py .......ss                                              [ 27%]
gcore/bmp_write.py ........                                              [ 27%]
gcore/cog.py .......................................ss.................. [ 28%]
..............                                                           [ 28%]
gcore/colortable.py ..                                                   [ 28%]
gcore/driver_algorithms.py .                                             [ 28%]
gcore/envi_read.py ........                                              [ 28%]
gcore/gcps2geotransform.py .........                                     [ 28%]
gcore/gdal_stats.py .................................................... [ 28%]
...........................................                              [ 28%]
gcore/geoloc.py ............................                             [ 28%]
gcore/gtiff_subdatasetinfo.py ....                                       [ 28%]
gcore/gtiff_write.py ....................................                [ 28%]
gcore/hdf4_read.py ..................ssssssssssss...................s... [ 29%]
...                                                                      [ 29%]
gcore/hdf4_write.py .................................................... [ 29%]
........................................................................ [ 29%]
..                                                                       [ 29%]
gcore/hdf4multidim.py ss....ss../nix/store/2vsrgzgajjf28kpwyj18830ln50dvc0i-pytest-check-hook/nix-support/setup-hook: line 23: 41063 Trace/BPT trap: 5          /nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.gdal
<pre>.........................                                                [ 27%]
gcore/bmp_read.py .......ss                                              [ 27%]
gcore/bmp_write.py ........                                              [ 27%]
gcore/cog.py .......................................ss.................. [ 28%]
..............                                                           [ 28%]
gcore/colortable.py ..                                                   [ 28%]
gcore/driver_algorithms.py .                                             [ 28%]
gcore/envi_read.py ........                                              [ 28%]
gcore/gcps2geotransform.py .........                                     [ 28%]
gcore/gdal_stats.py .................................................... [ 28%]
...........................................                              [ 28%]
gcore/geoloc.py ............................                             [ 28%]
gcore/gtiff_subdatasetinfo.py ....                                       [ 28%]
gcore/gtiff_write.py ....................................                [ 28%]
gcore/hdf4_read.py ..................ssssssssssss...................s... [ 29%]
...                                                                      [ 29%]
gcore/hdf4_write.py .................................................... [ 29%]
........................................................................ [ 29%]
..                                                                       [ 29%]
gcore/hdf4multidim.py ss....ss../nix/store/b4pygvavwhcx03gga4325iraz1x6pcvs-pytest-check-hook/nix-support/setup-hook: line 23: 49055 Trace/BPT trap: 5          /nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
