From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Sat, 27 Sep 2025 05:34:26 +0000
Message-ID: <446331.c3341225868@nixpkgs.nixlore.dev>
In-Reply-To: <446331@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#issuecomment-3341225868
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446331`
Commit: [`47a5a7e05da4b5def40fc6f9b27f61a4bfb18f83`](https://github.com/NixOS/nixpkgs/commit/47a5a7e05da4b5def40fc6f9b27f61a4bfb18f83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47a5a7e05da4b5def40fc6f9b27f61a4bfb18f83..pull/446331/head))
Merge: [`7dda5dea575e928f74c7bc1c7b305fbe3361c44f`](https://github.com/NixOS/nixpkgs/commit/7dda5dea575e928f74c7bc1c7b305fbe3361c44f)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/18045519241

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :white_check_mark: 127 packages built:

- afterstep
- afterstep.man
- alsa-tools
- ardopc
- bespokesynth
- bespokesynth-with-vst2
- butt
- crowbar
- crowbar.dist
- csound
- dillo
- dillo-plus
- dillo.doc
- dillo.man
- ensemble-chorus
- eureka-editor
- faust2csound
- flamp
- fldigi
- fllog
- flmsg
- flpsed
- flrig
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- fltrator
- flwrap
- freecad
- gama
- giac-with-xcas
- giada
- gmsh
- jupyter-all
- jwm-settings-manager
- limesuiteWithGui
- liquidwar
- lmms
- minc_widgets
- mirtk
- mup
- nemu
- nestopia-ue
- new-session-manager
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- openems
- paulstretch
- python312Packages.gmsh
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python313Packages.gmsh
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- rakarrack
- seaview
- solfege
- tigervnc
- virtualgl
- virtualglLib
- vpv
- xautoclick
- xdiskusage
- yoshimi
- zynaddsubfx-fltk
- zynaddsubfx-fltk.doc

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :white_check_mark: 126 packages built:

- afterstep
- afterstep.man
- alsa-tools
- ardopc
- bespokesynth
- bespokesynth-with-vst2
- bumblebee
- butt
- crowbar
- crowbar.dist
- csound
- dillo
- dillo-plus
- dillo.doc
- dillo.man
- ensemble-chorus
- eureka-editor
- faust2csound
- flamp
- fldigi
- fllog
- flmsg
- flpsed
- flrig
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- fltrator
- flwrap
- freecad
- gama
- giac-with-xcas
- giada
- gmsh
- jupyter-all
- jwm-settings-manager
- limesuiteWithGui
- liquidwar
- minc_widgets
- mirtk
- mup
- nemu
- nestopia-ue
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- openems
- paulstretch
- python312Packages.gmsh
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python313Packages.gmsh
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- rakarrack
- seaview
- solfege
- tigervnc
- virtualgl
- virtualglLib
- vpv
- xautoclick
- xdiskusage
- yoshimi
- zynaddsubfx-fltk
- zynaddsubfx-fltk.doc

---
### `x86_64-darwin` (sandbox = true)

  :x: 56 packages failed to build:

- dillo-plus
- gama
- gmsh
- jupyter-all
- octave
- octaveFull
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- python313Packages.gmsh

  :white_check_mark: 13 packages built:

- dillo
- dillo.doc
- dillo.man
- fldigi
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- python312Packages.gmsh

---

Error logs: `x86_64-darwin`

dillo-plus
<pre>Making all in lout
make[1]: Entering directory &#x27;/nix/build/nix-9892-3273642263/source/lout&#x27;
clang++ -I. -I.. -I/usr/local/include -g -O2 -DD_DNS_THREADED -D_REENTRANT -DHAVE_CONFIG -D_THREAD_SAFE -Wall -W -Wno-unused-parameter -Waggregate-return -Wl,--no-as-needed -fno-rtti -fno-exceptions -c container.cc
clang++: warning: -Wl,--no-as-needed: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
In file included from container.cc:23:
In file included from ./container.hh:4:
In file included from ./object.hh:7:
./misc.hh:384:13: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  384 |       this-&gt;arrayExtra = NULL;
      |       ~~~~  ^
./misc.hh:388:21: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |               ~~~~  ^
./misc.hh:388:35: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |                                 ~ ^
3 errors generated.
make[1]: *** [Makefile:10: container.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-9892-3273642263/source/lout&#x27;
make: *** [Makefile:5: all] Error 2</pre>

gmsh
<pre>[ 94%] Building CXX object CMakeFiles/t18_cpp.dir/tutorials/c++/t18.cpp.o
[ 94%] Linking CXX executable t16_cpp
[ 94%] Built target t16_cpp
[ 94%] Building CXX object CMakeFiles/t19_cpp.dir/tutorials/c++/t19.cpp.o
[ 94%] Linking CXX executable t17_cpp
[ 94%] Linking CXX executable t18_cpp
[ 94%] Built target t17_cpp
[ 94%] Building CXX object CMakeFiles/t2_cpp.dir/tutorials/c++/t2.cpp.o
[ 94%] Built target t18_cpp
[ 94%] Building CXX object CMakeFiles/t20_cpp.dir/tutorials/c++/t20.cpp.o
[ 94%] Linking CXX executable t19_cpp
[ 94%] Built target t19_cpp
[ 94%] Building CXX object CMakeFiles/t21_cpp.dir/tutorials/c++/t21.cpp.o
[ 94%] Linking CXX executable t2_cpp
[ 94%] Linking CXX executable t20_cpp
[ 94%] Built target t2_cpp
[ 94%] Building CXX object CMakeFiles/t3_cpp.dir/tutorials/c++/t3.cpp.o
[ 94%] Built target t20_cpp
[ 94%] Building CXX object CMakeFiles/t4_cpp.dir/tutorials/c++/t4.cpp.o
[ 94%] Linking CXX executable t21_cpp</pre>

python313Packages.gmsh
<pre>[ 87%] Building C object CMakeFiles/shared.dir/contrib/hxt/core/src/hxt_sort.c.o
[ 87%] Building C object CMakeFiles/shared.dir/contrib/hxt/reparam/src/hxt_curvature.c.o
[ 87%] Building C object CMakeFiles/shared.dir/contrib/hxt/reparam/src/hxt_edge.c.o
[ 87%] Building C object CMakeFiles/shared.dir/contrib/hxt/reparam/src/hxt_linear_system.c.o
[ 87%] Building C object CMakeFiles/shared.dir/contrib/hxt/reparam/src/hxt_linear_system_lu.c.o
[ 87%] Building C object CMakeFiles/shared.dir/contrib/hxt/reparam/src/hxt_linear_system_petsc.c.o
[ 87%] Building C object CMakeFiles/shared.dir/contrib/hxt/reparam/src/hxt_mean_values.c.o
[ 88%] Building C object CMakeFiles/shared.dir/contrib/hxt/reparam/src/hxt_non_linear_solver.c.o
[ 88%] Building C object CMakeFiles/shared.dir/contrib/hxt/predicates/src/predicates.c.o
[ 88%] Building CXX object CMakeFiles/shared.dir/contrib/hxt/tetBR/src/hxt_boundary_recovery.cxx.o
[ 88%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_edgeRemoval.c.o
[ 88%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_smoothing.c.o
[ 88%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/HXTSPR.c.o
[ 88%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_tetColor.c.o
[ 88%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_tetDelaunay.c.o
[ 89%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_tetDelaunayReshape.c.o
[ 89%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_tetFlag.c.o
[ 89%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_tetMesh.c.o
[ 89%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_tetNodalSize.c.o
[ 89%] Building C object CMakeFiles/shared.dir/contrib/hxt/tetMesh/src/hxt_tetOpti.c.o</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 56 packages failed to build:

- dillo-plus
- gama
- gmsh
- jupyter-all
- octave
- octaveFull
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- python312Packages.gmsh

  :white_check_mark: 14 packages built:

- dillo
- dillo.doc
- dillo.man
- flamp
- fldigi
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- python313Packages.gmsh

---

Error logs: `aarch64-darwin`

dillo-plus
<pre>Making all in lout
make[1]: Entering directory &#x27;/nix/build/nix-19734-3186831321/source/lout&#x27;
clang++ -I. -I.. -I/usr/local/include -g -O2 -DD_DNS_THREADED -D_REENTRANT -DHAVE_CONFIG -D_THREAD_SAFE -Wall -W -Wno-unused-parameter -Waggregate-return -Wl,--no-as-needed -fno-rtti -fno-exceptions -c container.cc
clang++: warning: -Wl,--no-as-needed: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
In file included from container.cc:23:
In file included from ./container.hh:4:
In file included from ./object.hh:7:
./misc.hh:384:13: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  384 |       this-&gt;arrayExtra = NULL;
      |       ~~~~  ^
./misc.hh:388:21: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |               ~~~~  ^
./misc.hh:388:35: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |                                 ~ ^
3 errors generated.
make[1]: *** [Makefile:10: container.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-19734-3186831321/source/lout&#x27;
make: *** [Makefile:5: all] Error 2</pre>

gmsh
<pre>[ 75%] Building CXX object CMakeFiles/shared.dir/contrib/untangle/Lite_Sparse_Matrix.cpp.o
[ 76%] Building CXX object CMakeFiles/shared.dir/contrib/untangle/ICFS.cpp.o
[ 76%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/nglib_gmsh.cpp.o
[ 76%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/array.cpp.o
[ 76%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/bitarray.cpp.o
[ 76%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/hashtabl.cpp.o
[ 76%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/symbolta.cpp.o
[ 76%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/table.cpp.o
[ 76%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/flags.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/spbita2d.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/seti.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/optmem.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/sort.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/mystring.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/parthreads.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/dynamicmem.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/ngexception.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/profiler.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/linalg/densemat.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/linalg/polynomial.cpp.o</pre>

python312Packages.gmsh
<pre> 95/131 Test  #97: ../tutorials/t7.geo ....................................   Passed    0.37 sec
        Start  98: ../tutorials/t8.geo
 96/131 Test  #95: ../tutorials/t5.geo ....................................   Passed    0.82 sec
        Start  99: ../tutorials/t9.geo
 97/131 Test  #99: ../tutorials/t9.geo ....................................   Passed    0.18 sec
        Start 100: t1_cpp
 98/131 Test #100: t1_cpp .................................................   Passed    0.14 sec
        Start 101: t10_cpp
 99/131 Test #101: t10_cpp ................................................   Passed    2.81 sec
        Start 102: t11_cpp
100/131 Test  #89: ../tutorials/t19.geo ...................................   Passed    6.33 sec
        Start 103: t12_cpp
101/131 Test #103: t12_cpp ................................................   Passed    0.37 sec
        Start 104: t13_cpp
102/131 Test #104: t13_cpp ................................................   Passed    0.31 sec
        Start 105: t14_cpp
103/131 Test #102: t11_cpp ................................................   Passed    0.84 sec
        Start 106: t15_cpp
104/131 Test #106: t15_cpp ................................................   Passed    0.34 sec
        Start 107: t16_cpp</pre>
