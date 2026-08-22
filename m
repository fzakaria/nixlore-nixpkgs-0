From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gdal: 3.13.2 -> 3.13.3
Date: Sat, 22 Aug 2026 07:33:52 +0000
Message-ID: <553978.c5379033339@nixpkgs.nixlore.dev>
In-Reply-To: <553978@nixpkgs.nixlore.dev>
References: <553978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553978#issuecomment-5379033339
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553978`
Commit: `c2155367fd30c82f7345d7caeeafddc018c113d3`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- brlcad
- cloudcompare
- gplates
- otb
- python313Packages.pyotb
- python313Packages.pyradiomics
- python314Packages.pyotb
- python314Packages.pyradiomics
- supercell-wx
- therion
- vpv
- vtk_9_6

  :white_check_mark: 194 packages built:

- ants
- appcsxcad
- bambuddy
- c3d
- cai
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- ezminc
- f3d
- fittrackee
- freecad
- froide
- froide-govplan
- gdal (python314Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- grass
- haskellPackages.hgdal
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- mirtk
- mrtrix
- mysql-workbench
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- ocamlPackages.gdal
- ocamlPackages_latest.gdal
- octavePackages.dicom
- octavePackages.mapping
- openems
- openorienteering-mapper
- optiland
- osmscout-server
- overturemaps
- paraview
- parmmg
- pcl
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresql17Packages.postgis
- postgresqlPackages.postgis (postgresql18Packages.postgis)
- postgresql19Packages.postgis
- pyspread
- python313Packages.alphashape
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.bsuite
- python313Packages.cartopy
- python313Packages.dicom2nifti
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.drf-extra-fields
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fiona
- python313Packages.folium
- python313Packages.gdal
- python313Packages.gdcm
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.gstools
- python313Packages.inequality
- python313Packages.itk
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.netbox-documents
- python313Packages.ngff-zarr
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pygmt
- python313Packages.pykrige
- python313Packages.pyogrio
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.shimmy
- python313Packages.simpleitk
- python313Packages.streamlit-folium
- python313Packages.torchio
- python313Packages.vmas
- python313Packages.vtk
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.bsuite
- python314Packages.cartopy
- python314Packages.dicom2nifti
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap5
- python314Packages.drf-extra-fields
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.f3d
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
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ngff-zarr
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.pygmt
- python314Packages.pykrige
- python314Packages.pyogrio
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.simpleitk
- python314Packages.streamlit-folium
- python314Packages.torchio
- python314Packages.vtk
- python314Packages.wktutils
- pytrainer
- qcsxcad
- qgis
- qgis-ltr
- qmapshack
- rtabmap
- saga
- simpleitk
- sumo
- survex
- tunnelx
- udig
- umap
- valhalla
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>	287 - tile_expired_png32_memcached_default (Not Run)
	288 - download_tile_webp_memcached_default_0 (Not Run)
	289 - check_tile_webp_memcached_default_0 (Not Run)
	290 - remove_tile_webp_memcached_default_0 (Not Run)
	291 - download_tile_webp_memcached_default_1 (Not Run)
	292 - check_tile_webp_memcached_default_1 (Not Run)
	293 - remove_tile_webp_memcached_default_1 (Not Run)
	294 - dirty_and_status_webp_memcached_default (Not Run)
	295 - stats_urls_webp_memcached_default (Not Run)
	296 - tile_expired_webp_memcached_default (Not Run)
	297 - download_tile_add_tile_config_memcached_default_0 (Not Run)
	298 - check_tile_add_tile_config_memcached_default_0 (Not Run)
	299 - remove_tile_add_tile_config_memcached_default_0 (Not Run)
	300 - download_tile_add_tile_config_memcached_default_1 (Not Run)
	301 - check_tile_add_tile_config_memcached_default_1 (Not Run)
	302 - remove_tile_add_tile_config_memcached_default_1 (Not Run)
	303 - renderd_num_threads_memcached_default (Not Run)
	306 - tilejson_url_memcached_default (Not Run)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

brlcad
<pre>  asked CMake to find a package configuration file provided by &quot;TinyGLTF&quot;,
  but CMake did not find one.

  Could not find a package configuration file provided by &quot;TinyGLTF&quot; with any
  of the following names:

    TinyGLTF.cps
    tinygltf.cps
    TinyGLTFConfig.cmake
    tinygltf-config.cmake

  Add the installation prefix of &quot;TinyGLTF&quot; to CMAKE_PREFIX_PATH or set
  &quot;TinyGLTF_DIR&quot; to a directory containing one of the above files.  If
  &quot;TinyGLTF&quot; provides a separate development package or SDK, be sure it has
  been installed.
Call Stack (most recent call first):
  src/libgcv/plugins/gltf/CMakeLists.txt:1 (BRLCAD_Find_Package)

-- Configuring incomplete, errors occurred!</pre>

cloudcompare
<pre>/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = double]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
In file included from /nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include/QtCore/QTextStream:1,
                 from /build/source/libs/qCC_db/include/ccGLMatrixTpl.h:28:
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:114: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/nix/store/6fpbxpz5s96drl8al7bj1nam5p1rhjxq-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
make[1]: *** [CMakeFiles/Makefile2:7762: qCC/CMakeFiles/CloudCompare.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

gplates
<pre>      |                                          ~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             CSLConstList {aka const char* const*}
/build/source/src/file-io/GdalRasterWriter.cc: In function &#x27;std::vector&lt;GPlatesPropertyValues::RasterType::Type&gt; {anonymous}::get_supported_band_types(const char*)&#x27;:
/build/source/src/file-io/GdalRasterWriter.cc:138:61: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  138 |                 char **driver_metadata = driver-&gt;GetMetadata();
      |                                          ~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             CSLConstList {aka const char* const*}
/build/source/src/file-io/GdalRasterWriter.cc: In constructor &#x27;GPlatesFileIO::GDALRasterWriter::GDALRasterWriter(const QString&amp;, const GPlatesFileIO::RasterWriter::FormatInfo&amp;, unsigned int, unsigned int, unsigned int, GPlatesPropertyValues::RasterType::Type, bool)&#x27;:
/build/source/src/file-io/GdalRasterWriter.cc:440:65: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  440 |         char **file_driver_metadata = d_file_driver-&gt;GetMetadata();
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                                 |
      |                                                                 CSLConstList {aka const char* const*}
[ 25%] Building CXX object src/CMakeFiles/gplates-lib.dir/file-io/GMTFormatFlowlineExport.cc.o
make[2]: *** [src/CMakeFiles/gplates-lib.dir/build.make:3507: src/CMakeFiles/gplates-lib.dir/file-io/GdalRasterWriter.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:600: src/CMakeFiles/gplates-lib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

otb
<pre>-- Performing Test COMPILE_GDAL_HAS_OGR - Success
-- Performing Test GDAL_FORMATS_LIST
-- Performing Test GDAL_FORMATS_LIST - Success
-- Performing Test GDAL_HAS_JPEG
-- Performing Test GDAL_HAS_JPEG - Success
-- Performing Test GDAL_HAS_GTiff
-- Performing Test GDAL_HAS_GTiff - Success
-- Performing Test GDAL_CAN_CREATE_GTiff
Setting GDAL_CONFIG_CHECKING to ON. (all GDAL tests will run again)
CMake Error at Modules/ThirdParty/GDAL/otb-module-init.cmake:51 (message):
  Compiling Test GDAL_CAN_CREATE_GTiff - Failed

Call Stack (most recent call first):
  Modules/ThirdParty/GDAL/otb-module-init.cmake:66 (error_message)
  Modules/ThirdParty/GDAL/otb-module-init.cmake:125 (gdal_try_run)
  CMake/OTBModuleEnablement.cmake:290 (include)
  CMakeLists.txt:288 (include)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.pyradiomics
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: radiomics
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pyradiomics&#x27; derivation has version &#x27;3.1.0&#x27; but .dist-info/METADATA specifies version &#x27;3.0.1a1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

supercell-wx
<pre>Skipping duplicate zone: TNZ071 NW Blount
Skipping duplicate zone: VIZ001 St.Thomas...St. John.. and Adjacent Islands
Skipping duplicate zone: CAZ509 San Francisco Peninsula Coast
Processing states and territories file: /build/source/data/db/s_16ap26.dbf
Processing WFO file: /build/source/data/db/w_16ap26.dbf
[560/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/tabular_alphanumeric_block.cpp.o
[561/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/unlinked_contour_vector_packet.cpp.o
[562/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_reader.cpp.o
[563/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o
FAILED: [code=1] wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o
/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/g++ -DFMT_SHARED -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DSPDLOG_SHARED_LIB -I/build/source/external/hsluv-c/src -I/build/source/wxdata/include -I/build/source/wxdata/source -I/build/source/external/units/include -isystem /nix/store/0h5bizxank017bq7674x0z7qhgs54dzq-libxml2-2.15.3-dev/include/libxml2 -Wno-error=deprecated-declarations -Wno-error=free-nonheap-object -Wno-error=maybe-uninitialized -Wno-error=restrict -Wno-error=stringop-overflow -DQT_NO_USE_NODISCARD_FILE_OPEN -DBOOST_ALL_NO_LIB -O3 -DNDEBUG -std=c++20 -Wall -Wextra -Wpedantic -Werror -Wno-maybe-uninitialized -g -MD -MT wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o -MF wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o.d -o wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o -c /build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp
/build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp: In member function &#x27;bool scwx::zip::ZipStreamWriter::Impl::AddFile(const std::string&amp;, const T&amp;, zip_flags_t)&#x27;:
/build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp:370:9: error: &#x27;memcpy&#x27; is not a member of &#x27;std&#x27;; did you mean &#x27;wmemcpy&#x27;? [-Wtemplate-body]
  370 |    std::memcpy(buffer, content.data(), content.size());
      |         ^~~~~~
      |         wmemcpy
[564/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/storm_tracking_information_message.cpp.o
[565/823] Building CXX object external/date/CMakeFiles/date-tz.dir/src/tz.cpp.o
[566/823] Automatic MOC and UIC for target scwx-qt
ninja: build stopped: subcommand failed.</pre>

therion
<pre>      |                                ^~~~~~
/build/source/src/therion-core/th2ddataobject.cxx: In member function &#x27;void th2ddataobject::parse_u_subtype(const char*)&#x27;:
/build/source/src/therion-core/th2ddataobject.cxx:211:28: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  211 |     throw thexception(fmt::format(&quot;invalid subtype name -- {}&quot;, subtype));
      |                            ^~~~~~
/build/source/src/therion-core/th2ddataobject.cxx: In function &#x27;void th2dparse_scale(const char*, int&amp;, double&amp;)&#x27;:
/build/source/src/therion-core/th2ddataobject.cxx:221:30: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  221 |       throw thexception(fmt::format(&quot;invalid scale -- {}&quot;, spec));
      |                              ^~~~~~
make[2]: *** [src/therion-core/CMakeFiles/therion-core.dir/build.make:86: src/therion-core/CMakeFiles/therion-core.dir/th2ddataobject.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5327: src/therion-core/CMakeFiles/therion-core.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 35%] Building CXX object loch/CMakeFiles/loch.dir/lxRender.cxx.o
[ 35%] Building CXX object loch/CMakeFiles/loch.dir/lxSScene.cxx.o
[ 36%] Building CXX object loch/CMakeFiles/loch.dir/lxSView.cxx.o
[ 37%] Building CXX object loch/CMakeFiles/loch.dir/lxSStats.cxx.o
[ 37%] Building CXX object loch/CMakeFiles/loch.dir/lxTriGeom.cxx.o
[ 38%] Linking CXX executable loch
[ 38%] Built target loch
make: *** [Makefile:136: all] Error 2</pre>

vpv
<pre>[ 88%] Building CXX object CMakeFiles/libvpv.dir/src/icons.cpp.o
[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/OpenGLDebug.cpp.o
[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/collection_expression.cpp.o
[ 90%] Building CXX object CMakeFiles/libvpv.dir/src/strutils.cpp.o
[ 91%] Building CXX object CMakeFiles/libvpv.dir/src/globals.cpp.o
[ 92%] Building CXX object CMakeFiles/libvpv.dir/src/dragndrop.cpp.o
[ 92%] Building C object CMakeFiles/libvpv.dir/external/imgui/examples/libs/gl3w/GL/gl3w.c.o
[ 93%] Building CXX object CMakeFiles/libvpv.dir/luafiles.cpp.o
[ 94%] Building CXX object CMakeFiles/libvpv.dir/src/FuzzyFinder.cpp.o
[ 95%] Building C object CMakeFiles/libvpv.dir/src/wrapplambda.c.o
/build/source/src/ImageCollection.cpp: In function &#x27;std::vector&lt;std::filesystem::__cxx11::path&gt; unpack_gdal_subdatasets(const std::string&amp;)&#x27;:
/build/source/src/ImageCollection.cpp:376:40: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  376 |     char** subdatasets = g-&gt;GetMetadata(&quot;SUBDATASETS&quot;);
      |                          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
      |                                        |
      |                                        CSLConstList {aka const char* const*}
make[2]: *** [CMakeFiles/libvpv.dir/build.make:359: CMakeFiles/libvpv.dir/src/ImageCollection.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1239: CMakeFiles/libvpv.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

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
  /nix/store/8ylkjzin6rpl4wnrhdr322rvay5nrh5i-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
