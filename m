From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 4.6.2 -> 4.6.3
Date: Fri, 10 Oct 2025 16:17:26 +0000
Message-ID: <450323.r3324585479@nixpkgs.nixlore.dev>
In-Reply-To: <450323@nixpkgs.nixlore.dev>
References: <450323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450323#pullrequestreview-3324585479
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450323`
Commit: `3e9ba37ba7f9062bcd340c6be9677a9a5e246b5e`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 51 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- cloudcompare
- csxcad
- entwine
- ezminc
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-qsi
- indi-full
- indi-full-nonfree
- itk_5_2
- kstars
- mirtk
- nodePackages_latest.joplin
- openems
- openorienteering-mapper
- osmscout-server
- otb
- phd2
- previewqt
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- qcsxcad
- qcsxcad.dev
- qmapshack
- rtabmap

  :white_check_mark: 491 packages built:

- ants
- bluesky-pds
- btc-rpc-explorer
- c3d
- cfitsio
- cfitsio.bin
- cfitsio.dev
- cfitsio.doc
- chatd
- elastix
- elmerfem
- ente-desktop
- exhibit
- expliot
- expliot.dist
- f3d
- f3d.man
- factoriolab
- faircamp
- fitsverify
- freecad
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gancio
- gdal (python313Packages.gdal)
- gdalMinimal
- gdcm
- gildas
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimp.devdoc (gimpPlugins.gimp.devdoc)
- gimpPlugins.gmic
- gimpPlugins.lightning
- gmt
- gnuastro
- gplates
- grass
- gwyddion
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- imager
- imaginary
- imgproxy
- immich
- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-gige
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-pentax
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-with-drivers
- indilib
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- joplin (nodePackages.joplin)
- kdePackages.gwenview
- kdePackages.gwenview.debug
- kdePackages.gwenview.dev
- kdePackages.gwenview.devtools
- labplot
- lemmy-ui
- librechat
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- mastodon
- merkaartor
- mrtrix
- mysql-workbench
- netlify-cli
- nip2
- nufraw
- nufraw-thumbnailer
- octavePackages.dicom
- octavePackages.mapping
- opencloud
- paraview
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- photoprism
- pingvin-share.backend
- pingvin-share.frontend
- pleroma
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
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
- psitransfer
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
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdal
- python312Packages.gdcm
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.gstools
- python312Packages.gstools.dist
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
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-stac
- python312Packages.rio-stac.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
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
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.gstools
- python313Packages.gstools.dist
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
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.scooby
- python313Packages.scooby.dist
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
- qgis
- qgis-ltr
- qq
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_1.ruby-vips
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_4.ruby-vips
- rubyPackages_3_5.ruby-vips
- saga
- sharkey
- simpleitk
- siril
- snapweb
- stellarium
- stellarsolver
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- ueberzugpp
- valhalla
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- waveterm
- ytfzf
- zipline

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>      Start 19: status_and_dirty_webp
21/25 Test #19: status_and_dirty_webp ............   Passed    2.03 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.00 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.01 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.00 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.00 sec

92% tests passed, 2 tests failed out of 25

Total Test time (real) = 163.53 sec

The following tests FAILED:
	  6 - render_expired (Timeout)
	  7 - render_list (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

cloudcompare
<pre>-- Install shared library: CCAppCommon
-- Install shared library: CC_FBO_LIB
-- Install shared library: CCPluginAPI
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
CMake Error at libs/qCC_db/extern/CCCoreLib/extern/nanoflann/CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

entwine
<pre>/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdCompressor::~ZstdCompressor()&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdDecompressor::decompress(char const*, unsigned long)&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdCompressor::ZstdCompressor(std::function&lt;void (char*, unsigned long)&gt;, int)&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdDecompressor::ZstdDecompressor(std::function&lt;void (char*, unsigned long)&gt;)&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdDecompressor::~ZstdDecompressor()&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [app/CMakeFiles/app.dir/build.make:151: app/entwine] Error 1
make[1]: *** [CMakeFiles/Makefile2:584: app/CMakeFiles/app.dir/all] Error 2
[100%] Linking CXX executable build-test
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdCompressor::compress(char const*, unsigned long)&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdCompressor::done()&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdCompressor::~ZstdCompressor()&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdDecompressor::decompress(char const*, unsigned long)&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdCompressor::ZstdCompressor(std::function&lt;void (char*, unsigned long)&gt;, int)&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdDecompressor::ZstdDecompressor(std::function&lt;void (char*, unsigned long)&gt;)&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: ../libentwine.so.3.1.0: undefined reference to `pdal::ZstdDecompressor::~ZstdDecompressor()&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [test/CMakeFiles/build-test.dir/build.make:106: test/build-test] Error 1
make[1]: *** [CMakeFiles/Makefile2:750: test/CMakeFiles/build-test.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

itk_5_2
<pre>-- Enabled ITKVideoCore, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKVideoFiltering, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKVideoIO, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKVoronoi, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKVtkGlue, requested by Module_ITKVtkGlue.
-- Enabled ITKWatersheds, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKZLIB, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled SimpleITKFilters, requested by Module_SimpleITKFilters.
-- Double correction test returned: 89255.0/1e22 = 8.9255e-18
CMake Error at Modules/ThirdParty/KWSys/src/KWSys/CMakeLists.txt:89 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

mirtk
<pre>unpacking source archive /nix/store/hdpqy4r2syr2wc5sg962r8sp2jyfq2mi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/share/doc/mirtk -DCMAKE_INSTALL_INFODIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/include -DCMAKE_INSTALL_SBINDIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/lipww56agijrm0qvl0r6lxpk3hljwvy6-mirtk-2.0.0-unstable-2025-02-27 -DWITH_VTK=ON -DMODULE_Deformable=ON -DMODULE_Mapping=ON -DMODULE_Scripting=ON -DMODULE_Viewer=ON -DMODULE_DrawEM=OFF -DWITH_TBB=ON -DWITH_GIFTICLIB=ON -DWITH_NIFTILIB=ON
CMake Error at CMakeLists.txt:29 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

nodePackages_latest.joplin
<pre>npm error gyp ERR! System Linux 6.16.9-zen1
npm error gyp ERR! command &quot;/nix/store/mdlbr2g2kp104dmkl3cg0d7cbh8hwnng-nodejs-24.9.0/bin/node&quot; &quot;/nix/store/mdlbr2g2kp104dmkl3cg0d7cbh8hwnng-nodejs-24.9.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/store/qc0k6kmq5wn2fax8zpm7w4hcwrw4n330-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/store/qc0k6kmq5wn2fax8zpm7w4hcwrw4n330-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v137&quot;
npm error gyp ERR! cwd /nix/store/qc0k6kmq5wn2fax8zpm7w4hcwrw4n330-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error gyp ERR! node -v v24.9.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/mdlbr2g2kp104dmkl3cg0d7cbh8hwnng-nodejs-24.9.0/bin/node /nix/store/mdlbr2g2kp104dmkl3cg0d7cbh8hwnng-nodejs-24.9.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/store/qc0k6kmq5wn2fax8zpm7w4hcwrw4n330-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/store/qc0k6kmq5wn2fax8zpm7w4hcwrw4n330-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/store/qc0k6kmq5wn2fax8zpm7w4hcwrw4n330-joplin-3.2.3/lib/node_modules/joplin/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm error node-pre-gyp ERR! System Linux 6.16.9-zen1
npm error node-pre-gyp ERR! command &quot;/nix/store/mdlbr2g2kp104dmkl3cg0d7cbh8hwnng-nodejs-24.9.0/bin/node&quot; &quot;/nix/store/qc0k6kmq5wn2fax8zpm7w4hcwrw4n330-joplin-3.2.3/lib/node_modules/joplin/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/store/qc0k6kmq5wn2fax8zpm7w4hcwrw4n330-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.9.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
/npm error A complete log of this run can be found in: /build/.npm/_logs/2025-10-10T07_53_39_727Z-debug-0.log
/</pre>

previewqt
<pre>-- Found OpenGL: /nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/3x5m49ikw6fa5ymrvi4x1l2vipv7y38g-vulkan-headers-1.4.321.0/include
-- Found Cups: /nix/store/9wwxm9xhq552xjp8n0wail1ayyjiqrbd-cups-2.4.14-lib/lib/libcups.so (found version &quot;2.4.14&quot;)
-- Found ImageMagick: /nix/store/zsgwxxssr3l89j5zkbcx905qwn2hvq5p-imagemagick-7.1.2-5/lib/libMagick++-7.Q16HDRI.so
-- Found PkgConfig: /nix/store/k9s1w95rqfr14lb5xms1lwzrq1yiinzz-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libraw&#x27;
--   Found libraw, version 0.21.4
-- Checking for module &#x27;libraw_r&#x27;
--   Found libraw_r, version 0.21.4
-- Found LibRaw: /nix/store/zy1cmp6p7k8q03mvj8dx0f5afhi02j1x-libraw-0.21.4-lib/lib/libraw.so (found version &quot;0.21.4&quot;)
CMake Error at /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find DevIL (missing: IL_LIBRARIES ILU_LIBRARIES IL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindDevIL.cmake:148 (find_package_handle_standard_args)
  CMakeLists.txt:278 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:540: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:549: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
SKIPPED [1] tests/symmetry/test_kpaths.py:21: No seek path present.
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/phonon/test_gruneisen.py:94: Phonopy not present
SKIPPED [1] tests/io/test_phonopy.py:243: Phonopy not present
SKIPPED [1] tests/analysis/test_bond_dissociation.py:533: could not import &#x27;openbabel&#x27;: No module named &#x27;openbabel&#x27;
SKIPPED [1] tests/analysis/test_bond_dissociation.py:538: could not import &#x27;openbabel&#x27;: No module named &#x27;openbabel&#x27;
1 failed, 3005 passed, 214 skipped, 450884 warnings in 123.92s (0:02:03)</pre>

Reviewed-by: returntoreality <returntoreality@users.noreply.github.com>
