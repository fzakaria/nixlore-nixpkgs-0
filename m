From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: move CXXFLAGS into env for structuredAttrs
Date: Mon, 16 Feb 2026 14:22:41 +0000
Message-ID: <490778.c3908760361@nixpkgs.nixlore.dev>
In-Reply-To: <490778@nixpkgs.nixlore.dev>
References: <490778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490778#issuecomment-3908760361
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490778`
Commit: `52ad3e180f67afe85d8cd73c620ec87be169aa9b`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- kazv
- libkazv

  :x: 13 packages failed to build:

- nitrokey-fido2-firmware
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist

  :white_check_mark: 522 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- angr-management
- angr-management.dist
- anime-downloader
- anime-downloader.dist
- antlr2
- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apostrophe
- appcsxcad
- atomic-operator
- atomic-operator.dist
- azahar
- babeldoc
- babeldoc.dist
- c3d
- calibre-web
- calibre-web.dist
- carburetor
- changedetection-io
- changedetection-io.dist
- cie-middleware-linux
- cloudcompare
- creds
- creds.dist
- cryptopp
- cryptopp.dev
- csxcad
- elastix
- elmerfem
- entwine
- eternal-terminal
- exhibit
- eyewitness
- ezminc
- f3d
- f3d.man
- freecad
- frigate
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gdalMinimal
- gdcm
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- gmt
- gnome-pass-search-provider
- gplates
- grass
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- howdy
- ibus-engines.uniemoji
- instawow
- instawow.dist
- itk (itk_5)
- itk_5_2
- knowsmore
- knowsmore.dist
- libpar2
- librelane
- librelane.dist
- linux-enable-ir-emitter
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- mealie
- mealie.dist
- megacmd
- megasync
- merkaartor
- mirtk
- mokuro
- mokuro.dist
- mov-cli
- mov-cli.dist
- mpd
- mpd-small
- mpd-small.doc
- mpd.doc
- mpd.man
- mrtrix
- mysql-workbench
- nco
- nzbget
- octavePackages.dicom
- octavePackages.mapping
- open-webui
- open-webui.dist
- openems
- openorienteering-mapper
- osc-cli
- osc-cli.dist
- osmscout-server
- ossia-score
- otb
- owocr
- owocr.dist
- paperless-ngx
- paperless-ngx.dist
- paraview
- parmmg
- parmmg.dev
- pcl
- pdal
- pdfding
- pdfding.dist
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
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
- puddletag
- puddletag.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.autofaiss
- python313Packages.autofaiss.dist
- python313Packages.avwx-engine
- python313Packages.avwx-engine.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.cleo
- python313Packages.cleo.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.epitran
- python313Packages.epitran.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.fire
- python313Packages.fire.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.fuzzywuzzy
- python313Packages.fuzzywuzzy.dist
- python313Packages.gdcm
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.itk
- python313Packages.jarowinkler
- python313Packages.jarowinkler.dist
- python313Packages.jiwer
- python313Packages.jiwer.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.levenshtein
- python313Packages.levenshtein.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llama-stack-client
- python313Packages.llama-stack-client.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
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
- python313Packages.nkdfu
- python313Packages.nkdfu.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.panphon
- python313Packages.panphon.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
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
- python313Packages.rapidfuzz
- python313Packages.rapidfuzz.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rigour
- python313Packages.rigour.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.ssg
- python313Packages.ssg.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.syncedlyrics
- python313Packages.syncedlyrics.dist
- python313Packages.thefuzz
- python313Packages.thefuzz.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- trytond (python313Packages.trytond)
- trytond.dist (python313Packages.trytond.dist)
- python313Packages.unstructured
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.unstructured.dist
- python313Packages.videocr
- python313Packages.videocr.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.attacut
- python314Packages.attacut.dist
- python314Packages.autofaiss
- python314Packages.autofaiss.dist
- python314Packages.avwx-engine
- python314Packages.avwx-engine.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.cleo
- python314Packages.cleo.dist
- python314Packages.comicapi
- python314Packages.comicapi.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.epitran
- python314Packages.epitran.dist
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.fiona
- python314Packages.fiona.dist
- python314Packages.fire
- python314Packages.fire.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.fuzzywuzzy
- python314Packages.fuzzywuzzy.dist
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
- python314Packages.gfal2-python
- python314Packages.gfal2-python.dist
- python314Packages.gfal2-util
- python314Packages.gfal2-util.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.itk
- python314Packages.jarowinkler
- python314Packages.jarowinkler.dist
- python314Packages.jiwer
- python314Packages.jiwer.dist
- python314Packages.levenshtein
- python314Packages.levenshtein.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.llama-stack-client
- python314Packages.llama-stack-client.dist
- python314Packages.manga-ocr
- python314Packages.manga-ocr.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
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
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.nkdfu
- python314Packages.nkdfu.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panphon
- python314Packages.panphon.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.rapidfuzz
- python314Packages.rapidfuzz.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rigour
- python314Packages.rigour.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.ssg
- python314Packages.ssg.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.syncedlyrics
- python314Packages.syncedlyrics.dist
- python314Packages.thefuzz
- python314Packages.thefuzz.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.trytond
- python314Packages.trytond.dist
- python314Packages.unstructured
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.unstructured.dist
- python314Packages.videocr
- python314Packages.videocr.dist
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
- rapidfuzz-cpp
- rockbox-utility
- rtabmap
- rucio
- rucio.dist
- saga
- securefs
- shadps4
- signal-backup-deduplicator
- simpleitk
- sirikali
- spotdl
- spotdl.dist
- streamcontroller
- streamrip
- streamrip.dist
- sumo
- supercell-wx
- survex
- therion
- tractor
- tractor.dist
- tts
- tts.dist
- tunnelx
- typ2docx
- typ2docx.dist
- udig
- ulauncher
- ulauncher.dist
- umap
- umap.dist
- unstructured-api
- valhalla
- vpkedit
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>                 from lib/usbd/usbd_conf.h:48,
                 from lib/usbd/usbd_def.h:55,
                 from src/device.c:8:
In function &#x27;__set_MSP&#x27;,
    inlined from &#x27;boot_st_bootloader&#x27; at src/device.c:978:5:
src/cmsis/core_cm4.h:93:28: warning: listing the stack pointer register &#x27;sp&#x27; in a clobber list is deprecated [-Wdeprecated]
   93 |   #define __ASM            __asm                                      /*!&lt; asm keyword for GNU Compiler */
      |                            ^~~~~
src/cmsis/cmsis_gcc.h:190:3: note: in expansion of macro &#x27;__ASM&#x27;
  190 |   __ASM volatile (&quot;MSR msp, %0\n&quot; : : &quot;r&quot; (topOfMainStack) : &quot;sp&quot;);
      |   ^~~~~
src/cmsis/core_cm4.h:93:28: note: the value of the stack pointer after an &#x27;asm&#x27; statement must be the same as it was before the statement
   93 |   #define __ASM            __asm                                      /*!&lt; asm keyword for GNU Compiler */
      |                            ^~~~~
src/cmsis/cmsis_gcc.h:190:3: note: in expansion of macro &#x27;__ASM&#x27;
  190 |   __ASM volatile (&quot;MSR msp, %0\n&quot; : : &quot;r&quot; (topOfMainStack) : &quot;sp&quot;);
      |   ^~~~~
make[1]: Leaving directory &#x27;/build/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>

python313Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff685eb9b0&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff685eb9b0&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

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
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 10.89s =</pre>

python314Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff503c8a70&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff503c8a70&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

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
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 10.88s =</pre>
