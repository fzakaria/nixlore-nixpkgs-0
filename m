From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gdal: 3.11.4 -> 3.12.0
Date: Sun, 14 Dec 2025 08:50:06 +0000
Message-ID: <462971.c3650493611@nixpkgs.nixlore.dev>
In-Reply-To: <462971@nixpkgs.nixlore.dev>
References: <462971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462971#issuecomment-3650493611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462971`
Commit: `e74ea94ba607daa2f73c233726cd9ae7684f2219`

---
### `x86_64-linux`

  :x: 44 packages failed to build:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- merkaartor
- mrtrix
- otb
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- simpleitk
- sumo
- umap
- umap.dist
- vtk-dicom

  :white_check_mark: 263 packages built:

- appcsxcad
- c3d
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
- mirtk
- mysql-workbench
- octavePackages.dicom
- octavePackages.mapping
- openems
- openorienteering-mapper
- osmscout-server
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
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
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
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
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
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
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
- python312Packages.sumo
- python312Packages.sumo.dist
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
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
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
- supercell-wx
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv
- vtk (vtk_9_5)
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

ants
<pre>-- AverageImages
-- simpleSynRegistration
-- CompositeTransformUtil
-- CreateDisplacementField
-- ConvertTransformFile
-- compareTwoTransforms
-- SuperResolution
-- TimeSCCAN
-- TextureCooccurrenceFeatures
-- TextureRunLengthFeatures
-- ImageIntensityStatistics
-- GetConnectedComponentsFeatureImages
-- DeNrrd
-- StackSlices
-- antsSurf VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- antsVol VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- GetMeshAndTopology VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- CheckTopology VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- WarpVTKPolyDataMultiTransform VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- Configuring incomplete, errors occurred!</pre>

apacheHttpdPackages.mod_tile
<pre>21/25 Test #19: status_and_dirty_webp ............   Passed    2.13 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.00 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.02 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.01 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.02 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 213.62 sec

The following tests FAILED:
          6 - render_expired (Timeout)
          7 - render_list (Timeout)
          8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

cloudcompare
<pre>/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = float]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
/nix/store/5f0nxzggzzqlfyn0gfcj83sna1igmsl3-qtbase-5.15.18-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:114: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/nix/store/5f0nxzggzzqlfyn0gfcj83sna1igmsl3-qtbase-5.15.18-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
[ 77%] Built target ccViewer
[ 78%] Linking CXX executable CloudCompare
Read from remote host gottlob: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

gplates
<pre>[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/RasterColourPalette.cc.o
[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/SceneLightingParameters.cc.o
[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/SessionMenu.cc.o
[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/SimpleGlobeOrientation.cc.o
[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/SingleColourScheme.cc.o
[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/SmallCircleCanvasToolWorkflow.cc.o
[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/SphericalGrid.cc.o
[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/Stars.cc.o
[ 43%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/Symbol.cc.o
[ 44%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/TextOverlay.cc.o
[ 44%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/TextOverlaySettings.cc.o
[ 44%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/TopologyCanvasToolWorkflow.cc.o
[ 44%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/TopologySectionsContainer.cc.o
[ 44%] Building CXX object src/CMakeFiles/gplates-lib.dir/gui/TopologySectionsTable.cc.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [src/CMakeFiles/gplates-lib.dir/build.make:6012: src/CMakeFiles/gplates-lib.dir/gui/PythonManager.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:600: src/CMakeFiles/gplates-lib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

merkaartor
<pre>      |                                    |
      |                                    const OGRSpatialReference*
/build/source/src/ImportExport/ImportExportGdal.cpp:393:71: error: invalid conversion from &#x27;const OGRFieldDefn*&#x27; to &#x27;OGRFieldDefn*&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  393 |                         OGRFieldDefn  *fd = poFeature-&gt;GetFieldDefnRef(i);
      |                                             ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~
      |                                                                       |
      |                                                                       const OGRFieldDefn*
[ 60%] Building CXX object CMakeFiles/merkaartor.dir/src/common/MapView.cpp.o
[ 60%] Building CXX object CMakeFiles/merkaartor.dir/src/common/Coord.cpp.o
/build/source/src/ImportExport/ImportExportGdal.cpp: In member function &#x27;virtual bool ImportExportGdal::export_(const QList&lt;Feature*&gt;&amp;)&#x27;:
/build/source/src/ImportExport/ImportExportGdal.cpp:158:25: warning: ignoring return value of function declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  158 |     poLayer-&gt;CreateField( &amp;oField );
      |     ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
/build/source/src/ImportExport/ImportExportGdal.cpp:160:25: warning: ignoring return value of function declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  160 |     poLayer-&gt;CreateField( &amp;oField );
      |     ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
make[2]: *** [CMakeFiles/merkaartor.dir/build.make:1328: CMakeFiles/merkaartor.dir/src/ImportExport/ImportExportGdal.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:148: CMakeFiles/merkaartor.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

otb
<pre>/build/source/Modules/Core/Adapters/GdalAdapters/include/otbOGRFieldWrapper.h:63:27: note:   initializing argument 1 of &#x27;otb::ogr::FieldDefn::FieldDefn(OGRFieldDefn&amp;)&#x27;
   63 |   FieldDefn(OGRFieldDefn&amp; definition) : m_Definition(&amp;definition)
      |             ~~~~~~~~~~~~~~^~~~~~~~~~
make[2]: *** [Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/build.make:79: Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRFieldWrapper.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:7965: Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 19%] Building CXX object Modules/Core/Adapters/CurlAdapters/src/CMakeFiles/OTBCurlAdapters.dir/otbCurlHelperInterface.cxx.o
[ 19%] Built target OTBCommonHeaderTest2
[ 19%] Linking C shared library ../../../../lib/libotb6S.so
[ 19%] Linking CXX executable ../../../bin/OTBCommonHeaderTest1
[ 19%] Built target otb6S
[ 19%] Linking CXX executable ../../../bin/OTBITKHeaderTest1
[ 19%] Built target OTBObjectListHeaderTest1
[ 19%] Linking CXX shared library ../../../../../lib/libOTBCurlAdapters.so
[ 19%] Built target OTBCommonHeaderTest1
[ 19%] Built target OTBCurlAdapters
[ 19%] Built target OTBITKHeaderTest1
[ 19%] Linking CXX executable ../../../../bin/OTBBoostAdaptersHeaderTest1
[ 19%] Built target OTBBoostAdaptersHeaderTest1
make: *** [Makefile:166: all] Error 2</pre>

simpleitk
<pre>[ 99%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkSqrtImageFilter.cxx.o
[ 99%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkSquareImageFilter.cxx.o
[ 99%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkSubtractImageFilter.cxx.o
[ 99%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkTanImageFilter.cxx.o
[ 99%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkTernaryAddImageFilter.cxx.o
[100%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkTernaryMagnitudeImageFilter.cxx.o
[100%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkTernaryMagnitudeSquaredImageFilter.cxx.o
[100%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkVectorIndexSelectionCastImageFilter.cxx.o
[100%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkVectorMagnitudeImageFilter.cxx.o
[100%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKImageIntensity.dir/sitkXorImageFilter.cxx.o
[100%] Linking CXX static library ../../../lib/libSimpleITK_ITKImageIntensity-2.5.a
[100%] Built target SimpleITK_ITKImageIntensity
[100%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITKBasicFilters1.dir/sitkAdditionalProcedures.cxx.o
[100%] Linking CXX static library ../../../lib/libSimpleITKBasicFilters1-2.5.a
[100%] Built target SimpleITKBasicFilters1
[100%] Swig source to generate LUA wrapping
[100%] Building CXX object Wrapping/Lua/CMakeFiles/SimpleITKLuaModule_LUA.dir/SimpleITKLUA_wrap.cxx.o
[100%] Linking CXX shared module lib/SimpleITK.so
Read from remote host gottlob: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

sumo
<pre>[ 53%] Building CXX object src/guisim/CMakeFiles/guisim.dir/GUIVehicleControl.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Streckendefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Streckentypdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_VWunschentscheidungsdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_TEAPACDefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Verbindungsdefinition.cpp.o
[ 53%] Building CXX object src/guisim/CMakeFiles/guisim.dir/GUITransportableControl.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Verkehrszusammensetzungsdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Verlustzeitmessungsdefinition.cpp.o
[ 53%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Zeitenverteilungsdefinition.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Zeitschrittfaktor.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Zuflussdefinition.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser_Zusammensetzungsdefinition.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser__XKurvedefinition.cpp.o
[ 54%] Building CXX object src/netimport/vissim/typeloader/CMakeFiles/netimport_vissim_typeloader.dir/NIVissimSingleTypeParser__XVerteilungsdefinition.cpp.o
[ 54%] Linking CXX static library libguisim.a
[ 54%] Built target guisim
[ 54%] Linking CXX static library libnetimport_vissim_typeloader.a
[ 54%] Built target netimport_vissim_typeloader
make: *** [Makefile:146: all] Error 2</pre>

vtk-dicom
<pre>Call Stack (most recent call first):
  /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config.cmake:30 (include)
  /nix/store/isazd08x76rivw5awmg34gkxkd2jmz12-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:403 (find_package)
  /nix/store/isazd08x76rivw5awmg34gkxkd2jmz12-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  /nix/store/r6z8c95glpi6pbzcxwqfrqrb4m0wf1lz-gdcm-3.2.2/lib/gdcm-3.2/UseGDCM.cmake:24 (find_package)
  Source/CMakeLists.txt:166 (include)

CMake Error at /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config-common.cmake:264 (target_link_libraries):
  Cannot specify link libraries for target &quot;adios2::cxx11&quot; which is not built
  by this project.
Call Stack (most recent call first):
  /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config.cmake:30 (include)
  /nix/store/isazd08x76rivw5awmg34gkxkd2jmz12-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:403 (find_package)
  /nix/store/isazd08x76rivw5awmg34gkxkd2jmz12-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  /nix/store/r6z8c95glpi6pbzcxwqfrqrb4m0wf1lz-gdcm-3.2.2/lib/gdcm-3.2/UseGDCM.cmake:24 (find_package)
  Source/CMakeLists.txt:166 (include)

-- Configuring incomplete, errors occurred!</pre>
