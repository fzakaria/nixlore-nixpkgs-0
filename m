From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.7.0 -> 9.7.1
Date: Sun, 07 Dec 2025 11:25:07 +0000
Message-ID: <467270.c3621931208@nixpkgs.nixlore.dev>
In-Reply-To: <467270@nixpkgs.nixlore.dev>
References: <467270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467270#issuecomment-3621931208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467270`
Commit: `e33a605d6d2bdff9e7be402a4ab1bf11bdfe61e0`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- ants
- mrtrix
- python312Packages.vmas
- python312Packages.vmas.dist
- python313Packages.itk
- python313Packages.pyotb
- python313Packages.pyotb.dist
- vtk-dicom

  :white_check_mark: 334 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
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
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gdal (python313Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- gnudatalanguage
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- itk (itk_5)
- itk_5_2
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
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
- octavePackages.dicom
- octavePackages.mapping
- octavePackages.octproj
- openems
- openorienteering-mapper
- osm2pgsql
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
- python312Packages.basemap
- python312Packages.basemap.dist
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
- python312Packages.froide
- python312Packages.froide.dist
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
- python312Packages.labelbox
- python312Packages.labelbox.dist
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
- python312Packages.opensfm
- python312Packages.opensfm.dist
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
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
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
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.basemap
- python313Packages.basemap.dist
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
- python313Packages.opensfm
- python313Packages.opensfm.dist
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
- vtk-full
- vtkWithQt6
- xastir
- xygrib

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

python312Packages.vmas
<pre>ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-True-simple_world_comm] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-balance] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-balance] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-discovery] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-discovery] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-give_way] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-give_way] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-joint_passage] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-joint_passage] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-navigation] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-navigation] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-passage] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-passage] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-transport] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-transport] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-waterfall] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-waterfall] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-simple_world_comm] - OSError: [Errno 28] No space left on device
ERROR tests/test_wrappers/test_gymnasium_wrapper.py::test_gymnasium_wrapper[False-False-False-simple_world_comm] - OSError: [Errno 28] No space left on device
= 3 failed, 115 passed, 24 skipped, 107 deselected, 11 warnings, 884 errors in 2911.54s (0:48:31) =</pre>

python313Packages.itk
<pre>[ 12%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsqrBase.cxx.o
[ 12%] Generating ../../castxml_inputs/itkPathToImageFilter.xml
[ 12%] Generating ../../castxml_inputs/itkForwardFFTImageFilter.xml
[ 12%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsqrDense.cxx.o
[ 12%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsmrBase.cxx.o
[ 12%] Generating ../../castxml_inputs/itkHistogramToRunLengthFeaturesFilter.xml
[ 12%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsmrDense.cxx.o
[ 12%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/datapac/camsun.c.o
[ 12%] Generating ../../castxml_inputs/itkSphereMeshSource.xml
[ 12%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/mathews/simpson.c.o
[ 12%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/mathews/trapezod.c.o
[ 12%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spAllocate.c.o
[ 12%] Generating ../../castxml_inputs/itkRayCastInterpolateImageFunction.xml
[ 12%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spBuild.c.o
[ 12%] Generating ../../castxml_inputs/itkMaximumProjectionImageFilter.xml
[ 12%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spFactor.c.o
[ 12%] Generating ../../castxml_inputs/itkAbsImageFilter.xml
[ 12%] Generating ../../castxml_inputs/itkConstantPadImageFilter.xml
[ 12%] Generating ../../castxml_inputs/itkScalableAffineTransform.xml
[ 12%] Generating ../../castxml_inputs/vnl_matrix.xml</pre>

vtk-dicom
<pre>Call Stack (most recent call first):
  /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config.cmake:30 (include)
  /nix/store/hnyqxm2khf6h0vz1ij7i2kgl4mq8jcdl-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:403 (find_package)
  /nix/store/hnyqxm2khf6h0vz1ij7i2kgl4mq8jcdl-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  /nix/store/nsf6jin23l4swfk8jgq8pda87sbr1gjb-gdcm-3.2.1/lib/gdcm-3.2/UseGDCM.cmake:24 (find_package)
  Source/CMakeLists.txt:166 (include)

CMake Error at /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config-common.cmake:264 (target_link_libraries):
  Cannot specify link libraries for target &quot;adios2::cxx11&quot; which is not built
  by this project.
Call Stack (most recent call first):
  /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config.cmake:30 (include)
  /nix/store/hnyqxm2khf6h0vz1ij7i2kgl4mq8jcdl-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:403 (find_package)
  /nix/store/hnyqxm2khf6h0vz1ij7i2kgl4mq8jcdl-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  /nix/store/nsf6jin23l4swfk8jgq8pda87sbr1gjb-gdcm-3.2.1/lib/gdcm-3.2/UseGDCM.cmake:24 (find_package)
  Source/CMakeLists.txt:166 (include)

-- Configuring incomplete, errors occurred!</pre>
