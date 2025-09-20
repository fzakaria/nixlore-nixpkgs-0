From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.6.1 -> 9.7.0
Date: Sat, 20 Sep 2025 13:24:29 +0000
Message-ID: <444523.c3314968062@nixpkgs.nixlore.dev>
In-Reply-To: <444523@nixpkgs.nixlore.dev>
References: <444523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444523#issuecomment-3314968062
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#444523](https://github.com/NixOS/nixpkgs/pull/444523)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444523`
Commit: [`26a74f02d64c9d9e4d7f4f208c15ce4d47681e61`](https://github.com/NixOS/nixpkgs/commit/26a74f02d64c9d9e4d7f4f208c15ce4d47681e61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26a74f02d64c9d9e4d7f4f208c15ce4d47681e61..pull/444523/head))
Merge: [`0885c85aec55a7b094aef350f6ddb8fec0ec09b7`](https://github.com/NixOS/nixpkgs/commit/0885c85aec55a7b094aef350f6ddb8fec0ec09b7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17875191704

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- merkaartor
- pytrainer
- pytrainer.dist

  :x: 404 packages failed to build:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- expliot
- expliot.dist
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
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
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
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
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
- python312Packages.basemap
- python312Packages.basemap.dist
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
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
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
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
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
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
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
- python313Packages.basemap
- python313Packages.basemap.dist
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
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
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
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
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
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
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

  :white_check_mark: 29 packages built:

- gnudatalanguage
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
- nominatim
- nominatim.dist
- octavePackages.octproj
- osm2pgsql
- proj
- proj.dev
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- spatialite-gui
- spatialite-tools
- xastir
- xygrib

---

Error logs: `x86_64-linux`

gdal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/build/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 16021 passed, 1591 skipped, 37 deselected, 5 xfailed in 1001.29s (0:16:41) =
100 - done.</pre>

gdalMinimal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/build/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 14306 passed, 3126 skipped, 42 deselected, 5 xfailed in 474.10s (0:07:54) =
100 - done.</pre>

python312Packages.gdal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/build/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 16021 passed, 1591 skipped, 37 deselected, 5 xfailed in 1019.62s (0:16:59) =
100 - done.</pre>

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- merkaartor
- pytrainer
- pytrainer.dist

  :x: 368 packages failed to build:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- cloudcompare
- csxcad
- elmerfem
- entwine
- exhibit
- expliot
- expliot.dist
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
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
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
- otb
- paraview
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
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
- python312Packages.basemap
- python312Packages.basemap.dist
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
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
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
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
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
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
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
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.basemap
- python313Packages.basemap.dist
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
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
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
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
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
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
- qmapshack
- rtabmap
- saga
- sumo
- survex
- therion
- tunnelx
- valhalla
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

  :white_check_mark: 29 packages built:

- gnudatalanguage
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
- nominatim
- nominatim.dist
- octavePackages.octproj
- osm2pgsql
- proj
- proj.dev
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- spatialite-gui
- spatialite-tools
- xastir
- xygrib

---

Error logs: `aarch64-linux`

gdal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/build/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 16018 passed, 1593 skipped, 38 deselected, 5 xfailed in 555.63s (0:09:15) =
100 - done.</pre>

gdalMinimal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/build/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 14303 passed, 3128 skipped, 43 deselected, 5 xfailed in 301.90s (0:05:01) =
100 - done.</pre>

python312Packages.gdal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/build/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 16018 passed, 1593 skipped, 38 deselected, 5 xfailed in 547.57s (0:09:07) =
100 - done.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- merkaartor

  :x: 215 packages failed to build:

- ants
- c3d
- elastix
- elmerfem
- f3d
- froide-govplan
- froide-govplan.dist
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
- octavePackages.dicom
- octavePackages.mapping
- openorienteering-mapper
- paraview
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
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
- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.f3d
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.gdal
- python312Packages.gdcm
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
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
- python312Packages.libpysal
- python312Packages.libpysal.dist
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
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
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
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.basemap
- python313Packages.basemap.dist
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
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.gdcm
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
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
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- saga
- spatialite-gui
- survex
- udig
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- xygrib

  :white_check_mark: 22 packages built:

- gnudatalanguage
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
- nominatim
- nominatim.dist
- octavePackages.octproj
- osm2pgsql
- proj
- proj.dev
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- spatialite-tools

---

Error logs: `x86_64-darwin`

gdal
<pre>pyscripts/test_gdal_merge.py .......                                     [ 98%]
pyscripts/test_gdal_pansharpen.py ....                                   [ 98%]
pyscripts/test_gdal_polygonize.py ..........                             [ 99%]
pyscripts/test_gdal_proximity.py .....                                   [ 99%]
pyscripts/test_gdal_retile.py .............                              [ 99%]
pyscripts/test_gdal_sieve.py ....                                        [ 99%]
pyscripts/test_gdal_utils.py ..............                              [ 99%]
pyscripts/test_gdalattachpct.py ..                                       [ 99%]
pyscripts/test_gdalbuildvrtofvrt.py ...                                  [ 99%]
pyscripts/test_gdalcompare.py ..............                             [ 99%]
pyscripts/test_gdalinfo_py.py ..........                                 [ 99%]
pyscripts/test_gdallocationinfo_py.py ......                             [ 99%]
pyscripts/test_gdalmove.py ...                                           [ 99%]
pyscripts/test_ogr_layer_algebra.py .........                            [ 99%]
pyscripts/test_ogrinfo_py.py .............                               [ 99%]
pyscripts/test_ogrmerge.py .................................             [ 99%]
pyscripts/test_osr_util.py ...                                           [ 99%]
pyscripts/test_pct.py ............                                       [ 99%]
benchmark/test_gdalwarp.py ....                                          [ 99%]
benchmark/test_gtiff.py ..................</pre>

gdalMinimal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/nix/build/nix-build-gdal-minimal-3.11.0.drv-17881-4062254851/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 14128 passed, 3251 skipped, 45 deselected, 5 xfailed in 1504.02s (0:25:04) =
100 - done.</pre>

python312Packages.gdal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/nix/build/nix-build-gdal-3.11.0.drv-17881-4062254849/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 15712 passed, 1830 skipped, 40 deselected, 5 xfailed in 2807.87s (0:46:47) =
100 - done.</pre>

spatialite-gui
<pre>/nix/store/x2vdmpd4dbhyzlkika88r9c5glg500dj-wxwidgets-3.2.8.1/include/wx-3.2/wx/osx/brush.h:42:5: note: &#x27;wxBrush&#x27; has been explicitly marked deprecated here
   42 |     wxDEPRECATED_MSG(&quot;use wxBRUSHSTYLE_XXX constants&quot;)
      |     ^
/nix/store/x2vdmpd4dbhyzlkika88r9c5glg500dj-wxwidgets-3.2.8.1/include/wx-3.2/wx/defs.h:696:54: note: expanded from macro &#x27;wxDEPRECATED_MSG&#x27;
  696 |         #define wxDEPRECATED_MSG(msg) __attribute__((deprecated(msg)))
      |                                                      ^
MapView.cpp:2108:14: warning: &#x27;wxPen&#x27; is deprecated: use wxPENSTYLE_XXX constants [-Wdeprecated-declarations]
 2108 |   dc-&gt;SetPen(wxPen(wxColour(255, 255, 255), 1, wxSOLID));
      |              ^
/nix/store/x2vdmpd4dbhyzlkika88r9c5glg500dj-wxwidgets-3.2.8.1/include/wx-3.2/wx/osx/pen.h:56:5: note: &#x27;wxPen&#x27; has been explicitly marked deprecated here
   56 |     wxDEPRECATED_MSG(&quot;use wxPENSTYLE_XXX constants&quot;)
      |     ^
/nix/store/x2vdmpd4dbhyzlkika88r9c5glg500dj-wxwidgets-3.2.8.1/include/wx-3.2/wx/defs.h:696:54: note: expanded from macro &#x27;wxDEPRECATED_MSG&#x27;
  696 |         #define wxDEPRECATED_MSG(msg) __attribute__((deprecated(msg)))
      |                                                      ^
MapView.cpp:2108:14: warning: &#x27;wxPen&#x27; is deprecated: use wxPENSTYLE_XXX constants [-Wdeprecated-declarations]
 2108 |   dc-&gt;SetPen(wxPen(wxColour(255, 255, 255), 1, wxSOLID));
      |              ^
/nix/store/x2vdmpd4dbhyzlkika88r9c5glg500dj-wxwidgets-3.2.8.1/include/wx-3.2/wx/osx/pen.h:56:5: note: &#x27;wxPen&#x27; has been explicitly marked deprecated here
   56 |     wxDEPRECATED_MSG(&quot;use </pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- merkaartor

  :x: 214 packages failed to build:

- ants
- elmerfem
- f3d
- froide-govplan
- froide-govplan.dist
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
- octavePackages.dicom
- octavePackages.mapping
- openorienteering-mapper
- paraview
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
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
- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.f3d
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.gdal
- python312Packages.gdcm
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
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
- python312Packages.libpysal
- python312Packages.libpysal.dist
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
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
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
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.basemap
- python313Packages.basemap.dist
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
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.gdcm
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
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
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- saga
- spatialite-tools
- survex
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- xygrib

  :white_check_mark: 20 packages built:

- gnudatalanguage
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
- nominatim
- nominatim.dist
- octavePackages.octproj
- osm2pgsql
- proj
- proj.dev
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- spatialite-gui

---

Error logs: `aarch64-darwin`

gdal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/nix/build/nix-build-gdal-3.11.0.drv-54701-4280238937/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 15839 passed, 1719 skipped, 41 deselected, 5 xfailed in 1094.56s (0:18:14) =
100 - done.</pre>

gdalMinimal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/nix/build/nix-build-gdal-minimal-3.11.0.drv-54701-4280238938/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 14125 passed, 3253 skipped, 46 deselected, 5 xfailed in 620.39s (0:10:20) =
100 - done.</pre>

python312Packages.gdal
<pre>
&gt;       assert (
            wkt
            == &quot;&quot;&quot;COMPD_CS[&quot;TestMS&quot;,GEOGCS[&quot;NAD83(2011)&quot;,DATUM[&quot;NAD83_National_Spatial_Reference_System_2011&quot;,SPHEROID[&quot;GRS 1980&quot;,6378137,298.257222101004,AUTHORITY[&quot;EPSG&quot;,&quot;7019&quot;]],AUTHORITY[&quot;EPSG&quot;,&quot;1116&quot;]],PRIMEM[&quot;Greenwich&quot;,0],UNIT[&quot;degree&quot;,0.0174532925199433,AUTHORITY[&quot;EPSG&quot;,&quot;9122&quot;]],AXIS[&quot;Latitude&quot;,NORTH],AXIS[&quot;Longitude&quot;,EAST],AUTHORITY[&quot;EPSG&quot;,&quot;6318&quot;]],VERT_CS[&quot;NAVD88 height&quot;,VERT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]&quot;&quot;&quot;
        )
E       assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;
E
E         Skipping 368 identical leading characters in diff, use -v to show
E         - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
E         + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]

/nix/build/nix-build-gdal-3.11.0.drv-54701-4280238936/source/build/autotest/gcore/tiff_srs.py:1295: AssertionError
=========================== short test summary info ============================
FAILED gcore/tiff_srs.py::test_tiff_srs_read_compound_with_VerticalCitationGeoKey_only - assert &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27; == &#x27;COMPD_CS[&quot;Te...IS[&quot;Up&quot;,UP]]]&#x27;

  Skipping 368 identical leading characters in diff, use -v to show
  - RT_DATUM[&quot;North American Vertical Datum 1988&quot;,2005,AUTHORITY[&quot;EPSG&quot;,&quot;5103&quot;]],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
  + RT_DATUM[&quot;Derived California Orthometric Heights of 1988 epoch 2025&quot;,2005],UNIT[&quot;metre&quot;,1,AUTHORITY[&quot;EPSG&quot;,&quot;9001&quot;]],AXIS[&quot;Up&quot;,UP]]]
= 1 failed, 15839 passed, 1719 skipped, 41 deselected, 5 xfailed in 1105.42s (0:18:25) =
100 - done.</pre>

python313Packages.labelbox
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built labelbox-7.1.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.13-labelbox-7.1.1.drv-54701-4280238944/source/libs/labelbox/dist /nix/build/nix-build-python3.13-labelbox-7.1.1.drv-54701-4280238944/source/libs/labelbox
Unpacking to: unpacked/labelbox-7.1.1...OK
Repacking wheel as ./labelbox-7.1.1-py3-none-any.whl...OK
/nix/build/nix-build-python3.13-labelbox-7.1.1.drv-54701-4280238944/source/libs/labelbox
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for labelbox-7.1.1-py3-none-any.whl</pre>
