From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.elementpath: 5.0.3 -> 5.0.4
Date: Sun, 21 Sep 2025 13:11:18 +0000
Message-ID: <444883.c3315987439@nixpkgs.nixlore.dev>
In-Reply-To: <444883@nixpkgs.nixlore.dev>
References: <444883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444883#issuecomment-3315987439
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444883`
Commit: `351312ca3a89a5afc7fb2da178cc841f2989e0d7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- freecad
- python313Packages.ifcopenshell

  :white_check_mark: 177 packages built:

- ansible (ansible_2_19, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_19.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- ansible_2_18
- ansible_2_18.dist
- changedetection-io
- changedetection-io.dist
- cve-bin-tool
- cve-bin-tool.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- glasgow
- glasgow.dist
- home-assistant-component-tests.fints
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- pretix
- pretix-banktool
- pretix-banktool.dist
- pretix.dist
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.djangosaml2
- python312Packages.djangosaml2.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.elementpath
- python312Packages.elementpath.dist
- python312Packages.fints
- python312Packages.fints.dist
- python312Packages.ifcopenshell
- python312Packages.lib4sbom
- python312Packages.lib4sbom.dist
- python312Packages.lib4vex
- python312Packages.lib4vex.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.pysaml2
- python312Packages.pysaml2.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.reqif
- python312Packages.reqif.dist
- python312Packages.sbom2dot
- python312Packages.sbom2dot.dist
- python312Packages.sbom4files
- python312Packages.sbom4files.dist
- python312Packages.sepaxml
- python312Packages.sepaxml.dist
- python312Packages.ttp
- python312Packages.ttp.dist
- python312Packages.xmlschema
- python312Packages.xmlschema.dist
- python312Packages.yangson
- python312Packages.yangson.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.djangosaml2
- python313Packages.djangosaml2.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.elementpath
- python313Packages.elementpath.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.lib4sbom
- python313Packages.lib4sbom.dist
- python313Packages.lib4vex
- python313Packages.lib4vex.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.pysaml2
- python313Packages.pysaml2.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- sbom2dot (python313Packages.sbom2dot)
- sbom2dot.dist (python313Packages.sbom2dot.dist)
- python313Packages.sbom4files
- python313Packages.sbom4files.dist
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- python313Packages.yangson
- python313Packages.yangson.dist
- saldo
- sbom4files
- sbom4files.dist
- sbom4python
- sbom4python.dist
- sby
- strictdoc
- strictdoc.dist

---

Error logs: `x86_64-linux`

python313Packages.ifcopenshell
<pre>    inlined from ‘constexpr std::tuple<_T1, _T2>::tuple(const _T1&, const _T2&) [with bool _Dummy = true; typename std::enable_if<std::_TupleConstraints<_Dummy, _T1, _T2>::__is_implicitly_constructible<const _T1&, const _T2&>(), bool>::type <anonymous> = true; _T1 = CGAL::Vector_3<CGAL::Epeck>; _T2 = CGAL::Vector_3<CGAL::Epeck>]’ at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/tuple:2109:25,
    inlined from ‘CGAL::Lazy_rep_n<AT, ET, AC, EC, E2A, noprune, L>::Lazy_rep_n(const AC&, const EC&, LL&& ...) [with LL = {const CGAL::Vector_3<CGAL::Epeck>&, const CGAL::Vector_3<CGAL::Epeck>&}; AT = CGAL::Interval_nt<false>; ET = boost::multiprecision::number<boost::multiprecision::backends::gmp_rational>; AC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3<CGAL::Simple_cartesian<CGAL::Interval_nt<false> > >; EC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3<CGAL::Simple_cartesian<boost::multiprecision::number<boost::multiprecision::backends::gmp_rational> > >; E2A = CGAL::To_interval<boost::multiprecision::number<boost::multiprecision::backends::gmp_rational> >; bool noprune = false; L = {CGAL::Vector_3<CGAL::Epeck>, CGAL::Vector_3<CGAL::Epeck>}]’ at /nix/store/4p25zlp4ak5bx90nav75k4p7a188cs9q-cgal-5.6.2/include/CGAL/Lazy.h:665:61,
    inlined from ‘CGAL::Lazy_exact_nt<typename std::remove_cv<typename std::remove_reference<decltype (((const CGAL::Lazy_construction_nt<LK, AC, EC>*)this)->CGAL::Lazy_construction_nt<LK, AC, EC>::ec(CGAL::exact(CGAL::Lazy_construction_nt<LK, AC, EC>::operator()::l)...))>::type>::type> CGAL::Lazy_construction_nt<LK, AC, EC>::operator()(const L& ...) const [with L = {CGAL::Vector_3<CGAL::Epeck>, CGAL::Vector_3<CGAL::Epeck>}; LK = CGAL::Epeck; AC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3<CGAL::Simple_cartesian<CGAL::Interval_nt<false> > >; EC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3<CGAL::Simple_cartesian<boost::multiprecision::number<boost::multiprecision::backends::gmp_rational> > >]’ at /nix/store/4p25zlp4ak5bx90nav75k4p7a188cs9q-cgal-5.6.2/include/CGAL/Lazy.h:1329:16,
    inlined from ‘typename K::FT CGAL::operator*(const Vector_3<R>&, const Vector_3<R>&) [with K = Epeck]’ at /nix/store/4p25zlp4ak5bx90nav75k4p7a188cs9q-cgal-5.6.2/include/CGAL/Kernel/global_functions_3.h:1003:52,
    inlined from ‘CGAL::Comparison_result CGAL::TriangulationProjectionTraitsCartesianFunctors::Compare_along_axis<Traits>::operator()(const Point&, const Point&) const [with Traits = CGAL::Projection_traits_base_3<CGAL::Epeck>]’ at /nix/store/4p25zlp4ak5bx90nav75k4p7a188cs9q-cgal-5.6.2/include/CGAL/Kernel_23/internal/Projection_traits_base_3.h:344:25,
    inlined from ‘bool CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis<Traits>::operator()(const Point&, const Point&) const [with Traits = CGAL::Projection_traits_base_3<CGAL::Epeck>]’ at /nix/store/4p25zlp4ak5bx90nav75k4p7a188cs9q-cgal-5.6.2/include/CGAL/Kernel_23/internal/Projection_traits_base_3.h:367:31,
    inlined from ‘constexpr bool __gnu_cxx::__ops::_Iter_comp_iter<_Compare>::operator()(_Iterator1, _Iterator2) [with _Iterator1 = __gnu_cxx::__normal_iterator<CGAL::Point_3<CGAL::Epeck>*, std::vector<CGAL::Point_3<CGAL::Epeck> > >; _Iterator2 = __gnu_cxx::__normal_iterator<CGAL::Point_3<CGAL::Epeck>*, std::vector<CGAL::Point_3<CGAL::Epeck> > >; _Compare = CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis<CGAL::Projection_traits_base_3<CGAL::Epeck> >]’ at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/predefined_ops.h:158:30,
    inlined from ‘_RandomAccessIterator std::__unguarded_partition(_RandomAccessIterator, _RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator<CGAL::Point_3<CGAL::Epeck>*, vector<CGAL::Point_3<CGAL::Epeck> > >; _Compare = __gnu_cxx::__ops::_Iter_comp_iter<CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis<CGAL::Projection_traits_base_3<CGAL::Epeck> > >]’ at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1838:17,
    inlined from ‘_RandomAccessIterator std::__unguarded_partition_pivot(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator<CGAL::Point_3<CGAL::Epeck>*, vector<CGAL::Point_3<CGAL::Epeck> > >; _Compare = __gnu_cxx::__ops::_Iter_comp_iter<CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis<CGAL::Projection_traits_base_3<CGAL::Epeck> > >]’ at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1857:40,
    inlined from ‘void std::__introsort_loop(_RandomAccessIterator, _RandomAccessIterator, _Size, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator<CGAL::Point_3<CGAL::Epeck>*, vector<CGAL::Point_3<CGAL::Epeck> > >; _Size = long int; _Compare = __gnu_cxx::__ops::_Iter_comp_iter<CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis<CGAL::Projection_traits_base_3<CGAL::Epeck> > >]’ at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1889:38:
/nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/atomic_base.h:631:34: warning: ‘unsigned int __atomic_fetch_add_4(volatile void*, unsigned int, int)’ writing 4 bytes into a region of size 0 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-stringop-overflow-Wstringop-overflow=8;;]
  631 |       { return __atomic_fetch_add(&_M_i, __i, int(__m)); }
      |                ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
In function ‘void std::__introsort_loop(_RandomAccessIterator, _RandomAccessIterator, _Size, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator<CGAL::Point_3<CGAL::Epeck>*, vector<CGAL::Point_3<CGAL::Epeck> > >; _Size = long int; _Compare = __gnu_cxx::__ops::_Iter_comp_iter<CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis<CGAL::Projection_traits_base_3<CGAL::Epeck> > >]’:
cc1plus: note: destination object is likely at address zero
[  9%] Linking CXX shared library libgeometry_kernel_cgal.so
[  9%] Built target geometry_kernel_cgal
[  9%] Linking CXX shared library libIfcParse.so
[  9%] Built target IfcParse
make: *** [Makefile:156: all] Error 2</pre>
