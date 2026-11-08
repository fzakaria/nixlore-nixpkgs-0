From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: modernize
Date: Sun, 08 Nov 2026 12:36:23 +0000
Message-ID: <570076.c6721568718@nixpkgs.nixlore.dev>
In-Reply-To: <570076@nixpkgs.nixlore.dev>
References: <570076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570076#issuecomment-6721568718
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570076`
Commit: `d0344ebfe38972e90d3762ce8083ea903e855ea3`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- php82Extensions.pdlib

  ❌ 3 packages failed to build:

- photoview
- python314Packages.optiland
- optiland

  ✅ 90 packages built:

- dlib
- openturns
- elmerfem
- gdcm
- mirtk
- csxcad
- php84Extensions.pdlib
- linux-enable-ir-emitter
- php83Extensions.pdlib
- itk_5_2
- itk (itk_5)
- elastix
- ants
- octavePackages.dicom
- python313Packages.gdcm
- phpExtensions.pdlib (php85Extensions.pdlib)
- python313Packages.itk
- ezminc
- pcl
- cloudcompare
- c3d
- mrtrix
- python313Packages.medvol
- python313Packages.napari-nifti
- bambuddy
- appcsxcad
- python313Packages.opencv4Full
- python313Packages.openturns
- python313Packages.dicom2nifti
- python313Packages.simpleitk
- python313Packages.medpy
- howdy
- parmmg
- python314Packages.emerge
- openems
- python314Packages.dicom2nifti
- python313Packages.python-csxcad
- python314Packages.emsutil
- python314Packages.gdcm
- python314Packages.fast-simplification
- python314Packages.itk
- python313Packages.vtk
- python313Packages.pyvista
- python314Packages.medpy
- python313Packages.emsutil
- otb
- python313Packages.optiland
- python314Packages.opencv4Full
- python313Packages.ngff-zarr
- python313Packages.pyotb
- python313Packages.fast-simplification
- python313Packages.torchio
- python313Packages.mayavi
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.openturns
- python314Packages.medvol
- python314Packages.vtk
- qcsxcad
- simpleitk
- python314Packages.napari-nifti
- vtk (vtk_9_5)
- python314Packages.python-csxcad
- vtk-full
- vtkWithQt6
- python313Packages.emerge
- python314Packages.pyotb
- vtk-dicom
- paraview
- python314Packages.mayavi
- python314Packages.f3d
- exhibit
- vtk_9_6
- python313Packages.f3d
- python313Packages.multiscale-spatial-image
- python314Packages.pyradiomics
- python314Packages.torchio
- f3d
- freecad
- python313Packages.pyradiomics
- python314Packages.ngff-zarr
- python313Packages.gstools
- python314Packages.emmiai-noether
- rtabmap
- python314Packages.gstools
- python314Packages.pykrige
- python313Packages.pykrige
- python314Packages.multiscale-spatial-image
- python313Packages.emmiai-noether
- therion

---
### `aarch64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- php82Extensions.pdlib

  ❌ 4 packages failed to build:

- python313Packages.optiland
- python314Packages.optiland
- optiland
- photoview

  ✅ 63 packages built:

- dlib
- openturns
- phpExtensions.pdlib (php85Extensions.pdlib)
- elmerfem
- php84Extensions.pdlib
- php83Extensions.pdlib
- mirtk
- gdcm
- python313Packages.gdcm
- csxcad
- octavePackages.dicom
- itk_5_2
- ezminc
- appcsxcad
- python313Packages.dicom2nifti
- pcl
- python313Packages.openturns
- parmmg
- openems
- cloudcompare
- itk (itk_5)
- ants
- python314Packages.fast-simplification
- paraview
- python313Packages.vtk
- python314Packages.openturns
- python313Packages.python-csxcad
- python313Packages.pyvista
- python314Packages.gdcm
- python314Packages.pyvista
- python314Packages.vtk
- qcsxcad
- python314Packages.emmiai-noether
- python314Packages.emsutil
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- python314Packages.python-csxcad
- python314Packages.dicom2nifti
- python313Packages.emmiai-noether
- python313Packages.emsutil
- bambuddy
- python314Packages.gstools
- python313Packages.gstools
- f3d
- python314Packages.pykrige
- python313Packages.f3d
- python313Packages.pykrige
- python313Packages.fast-simplification
- vtk_9_6
- python314Packages.f3d
- python314Packages.emerge
- exhibit
- otb
- python314Packages.pyotb
- python313Packages.pyotb
- python313Packages.mayavi
- rtabmap
- python313Packages.emerge
- freecad
- python314Packages.mayavi
- therion

---
### `aarch64-darwin`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- php82Extensions.pdlib

  ❌ 8 packages failed to build:

- python313Packages.mayavi
- paraview
- python314Packages.mayavi
- vtk_9_6
- python314Packages.f3d
- f3d
- python313Packages.f3d
- optiland

  ✅ 42 packages built:

- dlib
- openturns
- php83Extensions.pdlib
- php84Extensions.pdlib
- phpExtensions.pdlib (php85Extensions.pdlib)
- python313Packages.openturns
- python313Packages.vtk
- gdcm
- bambuddy
- python313Packages.pyvista
- python313Packages.emsutil
- python314Packages.fast-simplification
- python313Packages.optiland
- python313Packages.fast-simplification
- python314Packages.openturns
- python314Packages.optiland
- itk (itk_5)
- python314Packages.vtk
- vtk (vtk_9_5)
- python314Packages.pyvista
- ants
- pcl
- python314Packages.gdcm
- python313Packages.emerge
- python313Packages.emmiai-noether
- parmmg
- python313Packages.gdcm
- python314Packages.emsutil
- vtk-dicom
- python314Packages.emerge
- vtkWithQt6
- octavePackages.dicom
- vtk-full
- python313Packages.dicom2nifti
- elmerfem
- python314Packages.emmiai-noether
- itk_5_2
- python314Packages.dicom2nifti
- python313Packages.gstools
- python314Packages.gstools
- python314Packages.pykrige
- python313Packages.pykrige

---

photoview
<pre>vendor/github.com/strukturag/libheif/go/heif/heif.go:640:78: cannot use uint32(chroma) (value of type uint32) as C.heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:53: cannot use uint32(colorspace) (value of type uint32) as C.heif_colorspace value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:73: cannot use uint32(chroma) (value of type uint32) as C.heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:684:45: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:690:46: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:696:54: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:702:60: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: too many errors
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:123133:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
123133 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set</pre>

python314Packages.optiland
<pre>tests/test_analysis.py::TestRadiantIntensity::test_intensity_autodiff[backend=torch]
  /build/source/optiland/materials/material.py:109: OptilandMaterialWarning: Material &#x27;bk7&#x27; matches exactly in multiple catalogs [&#x27;cdgm&#x27;, &#x27;hikari&#x27;, &#x27;hoya&#x27;, &#x27;lzos&#x27;, &#x27;ohara&#x27;, &#x27;schott&#x27;, &#x27;sumita&#x27;]; resolved to catalog &#x27;schott&#x27;. Pass catalog=&lt;name&gt; to disambiguate and silence this warning.
    file, self.material_data = self._retrieve_file()

tests/test_huygens_psf.py::TestHuygensPSF::test_view_invalid_projection
  /build/source/tests/test_huygens_psf.py:471: UserWarning: The PSF view has a high oversampling factor (4.13). Results may be inaccurate.
    psf_instance.view(projection=&quot;invalid_projection_type&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/nonsequential/test_nsq_refactor.py::TestCylindricalFrustumGeometry::test_axial_ray_misses - TypeError: unsupported operand type(s) for -: &#x27;numpy.ndarray&#x27; and &#x27;Tensor&#x27;
FAILED tests/nonsequential/test_nsq_refactor.py::TestCylindricalFrustumGeometry::test_radial_ray_hits - TypeError: unsupported operand type(s) for -: &#x27;numpy.ndarray&#x27; and &#x27;Tensor&#x27;
FAILED tests/nonsequential/test_nsq_refactor.py::TestCylindricalFrustumGeometry::test_ray_outside_z_range_misses - TypeError: unsupported operand type(s) for -: &#x27;numpy.ndarray&#x27; and &#x27;Tensor&#x27;
FAILED tests/nonsequential/test_nsq_refactor.py::TestCylindricalFrustumGeometry::test_normal_points_outward - TypeError: unsupported operand type(s) for -: &#x27;numpy.ndarray&#x27; and &#x27;Tensor&#x27;
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_ray_hits_annulus - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_ray_hits_inner_hole_misses - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_ray_outside_outer_radius_misses - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_parallel_ray_misses - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_normal_direction - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
= 9 failed, 11853 passed, 251 skipped, 2 xfailed, 2005 warnings in 128.69s (0:02:08) =</pre>

---

Error logs: `aarch64-linux`

python313Packages.optiland
<pre>    psf_instance.view(projection=&quot;invalid_projection_type&quot;)

tests/test_analysis.py::TestPupilAberration::test_initialization[backend=numpy]
tests/test_analysis.py::TestPupilAberration::test_generate_data[backend=numpy]
tests/test_analysis.py::TestPupilAberration::test_generate_data[backend=numpy]
tests/test_analysis.py::TestPupilAberration::test_view[backend=numpy]
  /build/source/optiland/raytrace/paraxial_ray_tracer.py:90: RuntimeWarning: invalid value encountered in divide
    u0 = (y1 - y0) / (epl_global - z0)

tests/test_analysis.py::TestIncoherentIrradiance::test_irradiance_autodiff[backend=torch]
tests/test_analysis.py::TestRadiantIntensity::test_intensity_autodiff[backend=torch]
  /build/source/optiland/materials/material.py:109: OptilandMaterialWarning: Material &#x27;bk7&#x27; matches exactly in multiple catalogs [&#x27;cdgm&#x27;, &#x27;hikari&#x27;, &#x27;hoya&#x27;, &#x27;lzos&#x27;, &#x27;ohara&#x27;, &#x27;schott&#x27;, &#x27;sumita&#x27;]; resolved to catalog &#x27;schott&#x27;. Pass catalog=&lt;name&gt; to disambiguate and silence this warning.
    file, self.material_data = self._retrieve_file()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/regression/test_golden_snapshots.py::test_golden_snapshot[backend=numpy-wide_fov] - AssertionError:
FAILED tests/regression/test_golden_snapshots.py::test_golden_snapshot[backend=torch-wide_fov] - AssertionError:
= 2 failed, 11860 passed, 251 skipped, 2 xfailed, 1996 warnings in 287.14s (0:04:47) =
/build/pytorch/third_party/ideep/mkl-dnn/third_party/xbyak_aarch64/src/util_impl_linux.h, 444: Can&#x27;t open MIDR_EL1 sysfs entry</pre>

python314Packages.optiland
<pre>tests/test_analysis.py::TestPupilAberration::test_initialization[backend=numpy]
tests/test_analysis.py::TestPupilAberration::test_generate_data[backend=numpy]
tests/test_analysis.py::TestPupilAberration::test_generate_data[backend=numpy]
tests/test_analysis.py::TestPupilAberration::test_view[backend=numpy]
  /build/source/optiland/raytrace/paraxial_ray_tracer.py:90: RuntimeWarning: invalid value encountered in divide
    u0 = (y1 - y0) / (epl_global - z0)

tests/test_analysis.py::TestIncoherentIrradiance::test_irradiance_autodiff[backend=torch]
tests/test_analysis.py::TestRadiantIntensity::test_intensity_autodiff[backend=torch]
  /build/source/optiland/materials/material.py:109: OptilandMaterialWarning: Material &#x27;bk7&#x27; matches exactly in multiple catalogs [&#x27;cdgm&#x27;, &#x27;hikari&#x27;, &#x27;hoya&#x27;, &#x27;lzos&#x27;, &#x27;ohara&#x27;, &#x27;schott&#x27;, &#x27;sumita&#x27;]; resolved to catalog &#x27;schott&#x27;. Pass catalog=&lt;name&gt; to disambiguate and silence this warning.
    file, self.material_data = self._retrieve_file()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/nonsequential/validation/test_invariant_batch_independence.py::test_bit_identical_across_batch_sizes - TypeError: sum(): argument &#x27;input&#x27; (position 1) must be Tensor, not numpy.n...
FAILED tests/nonsequential/validation/test_invariant_batch_independence.py::test_bounded_splitting_agrees_statistically_across_batch_sizes - TypeError: sum(): argument &#x27;input&#x27; (position 1) must be Tensor, not numpy.n...
FAILED tests/regression/test_golden_snapshots.py::test_golden_snapshot[backend=numpy-wide_fov] - AssertionError:
FAILED tests/regression/test_golden_snapshots.py::test_golden_snapshot[backend=torch-wide_fov] - AssertionError:
= 4 failed, 11858 passed, 251 skipped, 2 xfailed, 1996 warnings in 291.53s (0:04:51) =
/build/pytorch/third_party/ideep/mkl-dnn/third_party/xbyak_aarch64/src/util_impl_linux.h, 444: Can&#x27;t open MIDR_EL1 sysfs entry</pre>

photoview
<pre>      |     ^
# github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:123133:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
123133 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
In file included from /nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/statistics.h:14,
                 from /nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/image_transforms/assign_image.h:8,
                 from /nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/image_transforms/spatial_filtering.h:15,
                 from /nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/image_processing/scan_image.h:13,
                 from /nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/image_processing.h:11,
                 from /nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/dnn/input.h:10,
                 from /nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/dnn.h:13,
                 from facerec.cc:2:
/nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/statistics/lda.h: In function &#x27;std::pair&lt;double, double&gt; dlib::equal_error_rate(const std::vector&lt;double&gt;&amp;, const std::vector&lt;double&gt;&amp;)&#x27;:
/nix/store/527iwpnycqay02v5kiv6994ppr07wpkz-dlib-20.0.1/include/dlib/statistics/lda.h:199:5: note: parameter passing for argument of type &#x27;std::pair&lt;double, double&gt;&#x27; when C++17 is enabled changed to match C++14 in GCC 10.1
  199 |     )
      |     ^</pre>

---

Error logs: `aarch64-darwin`

python313Packages.mayavi
<pre>copying path &#x27;/nix/store/s0ivdhzwafa1nq23k50ckk1v4cqrdfnc-python3.13-configobj-5.0.9&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/56j8v6dz2q0rg637g7ql4s5k01bc6dzz-python3.13-dbus-python-1.4.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4dj01a79qwvm3jsspjk495fy0w45jhr3-python3.13-pyqt5-5.15.10&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3l3m2787miiwpnlrjq37g2yp5gy9kd8z-python3.13-traits-7.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/j8qi465fvr03r7ppy172zwazarkxxfb2-setuptools-build-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fi3d73r3m04zzr152w6fibx6s43cb9zd-python3.13-pyqt5-sip-12.17.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/yc8ka606pvpd2kn6qd8ry7cnmgdbk2fh-python3.13-dbus-python-1.4.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/wzpp3lnbbh1hrfz0qn5lz63bkfqq1vfr-python3.13-pyqt5-5.15.10-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fq1l6ldxv5jvb9wkapjfvhc6jc5jfh5h-python3.13-apptools-5.3.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/l6xb8axd0zp3n7wy5fkl9ff78mynfwiw-python3.13-pyface-8.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/dp1j389b3jb03y1lw5lsy96cackig8zm-python3.13-traitsui-8.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/15rx4y11fv0y6yh4rnnwpv44b8iskh2r-python3.13-envisage-7.0.4-unstable-2026-07-07&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>

paraview
<pre>In file included from /nix/store/p67fp5wf4k754n0dv20ilmgy8pw6pqm9-vtk-9.5.2/include/vtk/vtkIndent.h:16:
In file included from /nix/store/p67fp5wf4k754n0dv20ilmgy8pw6pqm9-vtk-9.5.2/include/vtk/vtkSystemIncludes.h:27:
In file included from /nix/store/p67fp5wf4k754n0dv20ilmgy8pw6pqm9-vtk-9.5.2/include/vtk/vtkIOStream.h:17:
In file included from /nix/store/2fyr30b4p3j8i79nlg8qlwy2vnw2qvg9-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/fstream:198:
In file included from /nix/store/2fyr30b4p3j8i79nlg8qlwy2vnw2qvg9-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/__filesystem/path.h:31:
In file included from /nix/store/2fyr30b4p3j8i79nlg8qlwy2vnw2qvg9-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/iomanip:558:
In file included from /nix/store/2fyr30b4p3j8i79nlg8qlwy2vnw2qvg9-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/deque:2559:
In file included from /nix/store/2fyr30b4p3j8i79nlg8qlwy2vnw2qvg9-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/functional:601:
In file included from /nix/store/2fyr30b4p3j8i79nlg8qlwy2vnw2qvg9-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/vector:314:
/nix/store/2fyr30b4p3j8i79nlg8qlwy2vnw2qvg9-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/__vector/vector.h:396:48: error: arithmetic on a pointer to an incomplete type &#x27;vtkStdString&#x27;
  396 |     return static_cast&lt;size_type&gt;(this-&gt;__end_ - this-&gt;__begin_);
      |                                   ~~~~~~~~~~~~ ^
/nix/var/nix/builds/nix-54128-1775024196/ParaView-v6.0.1/Utilities/VisItBridge/databases/readers/OpenFOAM/visit_vtkOpenFOAMReader.h:255:47: note: in instantiation of member function &#x27;std::vector&lt;vtkStdString&gt;::size&#x27; requested here
  255 |     { return static_cast&lt;int&gt;(this-&gt;CellZones.size()); }
      |                                               ^
/nix/store/p67fp5wf4k754n0dv20ilmgy8pw6pqm9-vtk-9.5.2/include/vtk/vtkOStreamWrapper.h:31:7: note: forward declaration of &#x27;vtkStdString&#x27;
   31 | class vtkStdString;
      |       ^
1 error generated.
ninja: build stopped: subcommand failed.</pre>

python314Packages.mayavi
<pre>copying path &#x27;/nix/store/kpc8ah3g7jlbxszxh3dq7yqql0vlhihc-libxslt-1.1.45-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bjgy72rrl8dbwsqgx2wx6m4b589j2b70-dbus-1.16.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8gwd3sbbfn2g56378la2i38ajd9ccv0s-python3.14-dbus-python-1.4.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3lp72mpgjc134hln9n8gyllx9wg638cy-qtbase-5.15.19&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9sz36n6w4bqb3nycajjhqrpycsrc6g4q-dbus-1.16.2-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/cc1db0g4nh3a5xd9wr5svk9f1q01q3fa-python3.14-dbus-python-1.4.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vp901rph0ybpdn9ks4izjk9zcpsc8mkk-python3.14-apptools-5.3.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4vk45m012cank42gpjzgh4fiszw4rszv-python3.14-pyface-8.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/91cx5x80sdkilql65n6babi10ghwwq1z-qtdeclarative-5.15.19&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/m2f1afpdpmjyl6wwciyjsg3hq51xj28h-qtbase-5.15.19-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/k9iw4pw163g4lxgj5i82anwfczi8yv7h-qtsvg-5.15.19&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/sw4i82f9ygcsm7nfb42ch1fsk8p71yca-qtsvg-5.15.19-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/x998r42lr0b99gn00cyk9lxwbslm08qi-qtbase-5.15.19-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/55c1qm4gjsnxg65lq189bqy6lhwv898i-qtdeclarative-5.15.19-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/5ibdcy8z3a123nc8fmzkncxhfb0q1l69-qtwebchannel-5.15.19&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/328185c23wrvmsrrwpi2hr5kfhlwb4z0-python3.14-pyqt5-5.15.10&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bnl34awi1j4yjll0flaawm80lkmdga4s-python3.14-traitsui-8.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/svrmi7hiza1bl64wm4aszha7mr24ihzx-python3.14-pyqt5-5.15.10-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/syyh1629vqnbf1i11l42iyw8dl0s2js3-python3.14-envisage-7.0.4-unstable-2026-07-07&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/f28cpkkswwvv7j3jyha5igxzqh8nbhq3-wrap-qt5-apps-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>
