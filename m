From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: fix CVE-2026-115504
Date: Sun, 25 Oct 2026 10:13:18 +0000
Message-ID: <578692.c6396366972@nixpkgs.nixlore.dev>
In-Reply-To: <578692@nixpkgs.nixlore.dev>
References: <578692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578692#issuecomment-6396366972
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578692`
Commit: `1b3d9e7db08aa38caf0dbb46a5f7c30cc14287ad`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- sharkey

  ❌ 14 packages failed to build:

- casacpp
- merkaartor
- python313Packages.casatasks
- python313Packages.casatools
- python313Packages.msticpy
- python313Packages.osmnx
- python314Packages.casatasks
- python314Packages.casatools
- froide-govplan
- python314Packages.msticpy
- python314Packages.osmnx
- siril
- cai
- froide

  ✅ 375 packages built:

- cfitsio
- casacore
- btc-rpc-explorer
- bluesky-pds
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- chuckya
- brlcad
- chatd
- ctpv
- aclpubcheck
- ants
- c3d
- appcsxcad
- elastix
- documenso
- elmerfem
- csxcad
- cloudcompare
- copyparty-full-buggy
- entwine
- ezminc
- factoriolab
- faircamp
- fitsverify
- exhibit
- docuseal
- ente-desktop
- f3d
- freecad
- gdal (python314Packages.gdal)
- gdalMinimal
- gdcm
- gancio
- gildas
- bambuddy
- gimp (gimpPlugins.gimp)
- geeqie
- gimpPlugins.gmic
- gimp-with-plugins
- gimpPlugins.resynthesizer
- gnuastro
- gplates
- gimpPlugins.lightning
- grass
- gwyddion
- gmt
- haskellPackages.gi-vips
- haskellPackages.hgdal
- imager
- imaginary
- imgproxy
- howdy
- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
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
- indi-3rdparty.indi-fishcamp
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
- indi-3rdparty.indi-qsi
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- greenlight
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-full-nonfree
- indi-with-drivers
- indilib
- itk (itk_5)
- itk_5_2
- exegol
- fittrackee
- indi-full
- koito
- kdePackages.gwenview
- labplot
- librechat
- lemmy-ui
- mapcache
- mapnik
- linux-enable-ir-emitter
- mapserver
- contact
- lanraragi
- kstars
- markitdown-mcp
- mirtk
- meshtastic
- mrtrix
- mapproxy
- mysql-workbench
- netlify-cli
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
- musicfree-desktop
- opencloud
- opencloud-production
- openems
- openorienteering-mapper
- openfoam
- otb
- overturemaps
- optiland
- pandera
- paraview
- parmmg
- pcl
- pdal
- papra
- discourse
- perlPackages.Tirex (perl5Packages.Tirex)
- phd2
- copyparty-most
- postgresql14Packages.postgis
- postgresql15Packages.ogr_fdw
- postgresql15Packages.postgis
- postgresql16Packages.ogr_fdw
- postgresql16Packages.postgis
- postgresql17Packages.ogr_fdw
- postgresql17Packages.postgis
- markitdown
- postgresqlPackages.postgis (postgresql18Packages.postgis)
- postgresqlPackages.ogr_fdw (postgresql18Packages.ogr_fdw)
- pleroma
- postgresql14Packages.ogr_fdw
- psitransfer
- previewqt
- photoprism
- immich
- alpaca
- netboxPlugins.netbox-documents
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.alphashape
- python313Packages.dicom2nifti
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- pyspread
- python313Packages.bsuite
- python313Packages.clu
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fiona
- python313Packages.folium
- python313Packages.gdal
- python313Packages.gdcm
- python313Packages.earth2studio
- python313Packages.geoarrow-pyarrow
- python313Packages.geopandas
- python313Packages.geodatasets
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.cartopy
- python313Packages.itk
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.gstools
- python313Packages.markitdown
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.mayavi
- python313Packages.meshtastic
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.dm-sonnet
- python313Packages.napari-nifti
- python313Packages.ngff-zarr
- python313Packages.multiscale-spatial-image
- python313Packages.obspy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.optiland
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.opencv4Full
- python313Packages.pdfplumber
- python313Packages.pandera
- python313Packages.daft
- python313Packages.plotnine
- python313Packages.pyiceberg
- python313Packages.pygmt
- python313Packages.pyogrio
- python313Packages.pygrib
- python313Packages.pyotb
- python313Packages.pyseries
- python313Packages.pykrige
- python313Packages.pyvips
- python313Packages.pyvista
- python313Packages.rasterio
- python313Packages.pyradiomics
- python313Packages.rio-stac
- python313Packages.rioxarray
- python313Packages.scooby
- python313Packages.python-csxcad
- python313Packages.simpleitk
- python313Packages.storage3
- python313Packages.rio-tiler
- python313Packages.mlcroissant
- python313Packages.supabase
- python313Packages.torchio
- python313Packages.layoutparser
- python313Packages.unstructured-inference
- python313Packages.vtk
- python313Packages.tensorflow-datasets
- python313Packages.wktutils
- python313Packages.shimmy
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.cartopy
- python314Packages.bsuite
- python313Packages.drf-extra-fields
- python314Packages.dicom2nifti
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap5
- python314Packages.drf-extra-fields
- python314Packages.earth2studio
- python313Packages.streamlit-folium
- python314Packages.emsutil
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.fiona
- python314Packages.folium
- python314Packages.gdcm
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.gstools
- python314Packages.inequality
- python314Packages.itk
- python314Packages.emerge
- python314Packages.layoutparser
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.lida
- python314Packages.f3d
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.mayavi
- python314Packages.daft
- python314Packages.momepy
- python314Packages.alphashape
- python313Packages.vmas
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.obspy
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.plotnine
- python314Packages.pygmt
- python314Packages.pygrib
- python314Packages.pyiceberg
- python314Packages.odc-geo
- python314Packages.pyogrio
- python314Packages.pykrige
- python314Packages.pyotb
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvips
- python314Packages.pyvista
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.ngff-zarr
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.scooby
- python314Packages.simpleitk
- python314Packages.storage3
- python314Packages.pyseries
- python314Packages.streamlit-folium
- python314Packages.torchio
- python314Packages.unstructured-inference
- python314Packages.supabase
- python314Packages.vtk
- python314Packages.wktutils
- python314Packages.morecantile
- python314Packages.markitdown
- qcsxcad
- python314Packages.meshtastic
- qmapshack
- pytrainer
- qgis
- qgis-ltr
- rtabmap
- rubyPackages.ruby-vips (rubyPackages_3_4.ruby-vips)
- rubyPackages_4_0.ruby-vips
- saga
- rocketchat-desktop
- sextractor
- simpleitk
- snapweb
- stellarium
- stellarsolver
- sumo
- repath-studio
- supercell-wx
- survex
- discourseAllPlugins
- sure
- tunnelx
- udig
- ueberzugpp
- umap
- therion
- vips
- vipsdisp
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6
- xapp-thumbnailers
- ytfzf
- zipline
- tocpdf
- rayforge
- postgresql19Packages.ogr_fdw
- python314Packages.mlcroissant
- python314Packages.shimmy
- python314Packages.vmas
- postgresql19Packages.postgis
- mastodon
- unstructured-api
- convertx

---

Error logs: `x86_64-linux`

casacpp
<pre>      |                                                      ^
/build/casa6/casatools/src/code/alma/MS2ASDM/MS2ASDM.cc:1031:48: warning: catching polymorphic type &#x27;class asdmbinaries::SDMDataObjectException&#x27; by value [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wcatch-value-Wcatch-value=8;;]
 1031 |     catch(asdmbinaries::SDMDataObjectException x){
      |                                                ^
/build/casa6/casatools/src/code/alma/MS2ASDM/MS2ASDM.cc:1036:21: warning: catching polymorphic type &#x27;class casacore::AipsError&#x27; by value [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wcatch-value-Wcatch-value=8;;]
 1036 |     catch(AipsError y){
      |                     ^
/build/casa6/casatools/src/code/alma/MS2ASDM/MS2ASDM.cc:1046:26: warning: catching polymorphic type &#x27;class std::exception&#x27; by value [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wcatch-value-Wcatch-value=8;;]
 1046 |     catch(std::exception zz){
      |                          ^~
/build/casa6/casatools/src/code/alma/MS2ASDM/MS2ASDM.cc: In member function &#x27;casacore::Bool casa::MS2ASDM::writeSource()&#x27;:
/build/casa6/casatools/src/code/alma/MS2ASDM/MS2ASDM.cc:1355:27: warning: catching polymorphic type &#x27;class casacore::AipsError&#x27; by value [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wcatch-value-Wcatch-value=8;;]
 1355 |           catch(AipsError x){
      |                           ^
/build/casa6/casatools/src/code/alma/MS2ASDM/MS2ASDM.cc:1375:50: warning: catching polymorphic type &#x27;class asdm::UniquenessViolationException&#x27; by value [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wcatch-value-Wcatch-value=8;;]
 1375 |         catch(asdm::UniquenessViolationException x){
      |                                                  ^
[ 38%] Linking CXX shared library libcasacpp_alma.so
[ 38%] Built target casacpp_alma
make: *** [Makefile:136: all] Error 2</pre>

merkaartor
<pre>make[2]: *** [CMakeFiles/merkaartor.dir/build.make:1384: CMakeFiles/merkaartor.dir/src/common/Document.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/src/ImportExport/ImportExportGdal.cpp: In member function &#x27;virtual bool ImportExportGdal::export_(const QList&lt;Feature*&gt;&amp;)&#x27;:
/build/source/src/ImportExport/ImportExportGdal.cpp:158:25: warning: ignoring return value of function declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Common-Attributes.html#index-warn_005funused_005fresultwarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  158 |     poLayer-&gt;CreateField( &amp;oField );
      |     ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
/build/source/src/ImportExport/ImportExportGdal.cpp:160:25: warning: ignoring return value of function declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Common-Attributes.html#index-warn_005funused_005fresultwarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  160 |     poLayer-&gt;CreateField( &amp;oField );
      |     ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
/build/source/src/Utils/SlippyMapWidget.cpp: In member function &#x27;void SlippyMapCache::preload(const Coord&amp;, const QString&amp;)&#x27;:
/build/source/src/Utils/SlippyMapWidget.cpp:414:11: warning: ignoring return value of &#x27;virtual bool QFile::open(QIODeviceBase::OpenMode)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  414 |     f.open(QIODevice::ReadOnly);
      |     ~~~~~~^~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/h7wxgv3wpq6vm4367px3jdg7k4dhf1hz-qtbase-6.12.0/include/QtCore/QFile:1,
                 from /build/source/src/Utils/SlippyMapWidget.cpp:3:
/nix/store/h7wxgv3wpq6vm4367px3jdg7k4dhf1hz-qtbase-6.12.0/include/QtCore/qfile.h:271:32: note: declared here
  271 |     QFILE_MAYBE_NODISCARD bool open(OpenMode flags) override;
      |                                ^~~~
make[1]: *** [CMakeFiles/Makefile2:148: CMakeFiles/merkaartor.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

python313Packages.osmnx
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/verify_min_deps.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13):
	uv_build==0.11.*
		wanted: ==0.11.*
		found: 0.12.5</pre>

python314Packages.osmnx
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/verify_min_deps.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14):
	uv_build==0.11.*
		wanted: ==0.11.*
		found: 0.12.5</pre>

siril
<pre>../src/gui/image_display.c: In function &#x27;remap&#x27;:
../src/gui/image_display.c:287:23: warning: variable &#x27;dst_i&#x27; set but not used [-Wunused-but-set-variable=]
  287 |                 guint dst_i = ((gfit.ry - 1 - y) * gfit.rx) * 4;
      |                       ^~~~~
[224/307] Compiling C object src/libsiril.a.p/gui_preferences.c.o
[225/307] Compiling C object src/libsiril.a.p/gui_PSF_list.c.o
[226/307] Compiling C object src/libsiril.a.p/gui_python_gui.c.o
[227/307] Compiling C object src/libsiril.a.p/gui_save_dialog.c.o
[228/307] Compiling C object src/libsiril.a.p/gui_photometric_cc.c.o
[229/307] Compiling C object src/libsiril.a.p/core_command.c.o
[230/307] Compiling C object src/libsiril.a.p/gui_registration.c.o
[231/307] Compiling C object src/libsiril.a.p/gui_remixer.c.o
[232/307] Compiling C object src/libsiril.a.p/gui_plot.c.o
[233/307] Compiling C++ object src/libsiril.a.p/opencv_guidedfilter.cpp.o
[234/307] Compiling C++ object src/libsiril.a.p/filters_deconvolution_estimate_kernel.cpp.o
[235/307] Compiling C++ object src/libsiril.a.p/filters_deconvolution_gf_estimate.cpp.o
[236/307] Compiling C++ object src/libsiril.a.p/filters_deconvolution_deconvolve.cpp.o
[237/307] Compiling C++ object src/libsiril.a.p/opencv_opencv.cpp.o
[238/307] Compiling C++ object src/libsiril.a.p/io_healpix_healpix.cpp.o
ninja: build stopped: subcommand failed.</pre>

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 9.34s ===================

Total CAI Session Cost: $0.000000</pre>
