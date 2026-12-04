From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsl: 2.8 -> 2.9, cleanup
Date: Fri, 04 Dec 2026 08:30:47 +0000
Message-ID: <596730.c7406033529@nixpkgs.nixlore.dev>
In-Reply-To: <596730@nixpkgs.nixlore.dev>
References: <596730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596730#issuecomment-7406033529
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596730`
Commit: `0e4aeb281fecbac374271233d73a29e1edbe907d`

---
### `x86_64-linux`

  ❌ 10 packages failed to build:

- python313Packages.casatools
- python313Packages.casatasks
- python313Packages.pygsl
- python314Packages.casatools
- python314Packages.casatasks
- python314Packages.pygsl
- snd
- xyce-parallel
- sageWithDoc
- sage

  ✅ 270 packages built:

- casacpp
- dieharder
- c99sh
- algol68g
- andi
- casacore
- cp2k
- applgrid
- clight
- apfelgrid
- crystfel-headless
- enblend-enfuse
- arc-theme
- giac-with-xcas
- capitaine-cursors
- gnuastro
- crystfel
- driversi686Linux.intel-vaapi-driver
- breeze-hacked-cursor-theme
- ezminc
- giac
- easyeffects
- diagrams-as-code
- gnudatalanguage
- adapta-gtk-theme
- gnuradioPackages.fosphor
- golden-cheetah
- advi
- avrdude
- fastcap
- gsl
- gqrx
- catppuccin-cursors
- haskellPackages.hmatrix-gsl
- haskellPackages.hmatrix-gsl-stats
- haskellPackages.hmatrix-special
- haskellPackages.hsignal
- haskellPackages.hstatistics
- gqrx-gr-audio
- gnuradioPackages.lora_sdr
- hepmc3 (python313Packages.hepmc3, python314Packages.hepmc3)
- hikounomizu
- dblatexFull
- gnomeExtensions.easyeffects-preset-selector
- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-astroasis
- asciidoc-full-with-plugins
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fli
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
- fim
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-3rdparty.indi-toupbase
- indi-full-nonfree
- indi-with-drivers
- indilib
- inkscape
- indi-full
- disorderfs
- inkscape-with-extensions
- intel-gpu-tools
- intel-vaapi-driver
- arx-libertatis
- iso-flags
- iso-flags-png-320x240
- asciidoc-full
- clevis
- k2pdfopt
- k40-whisperer
- rep (kakounePlugins.rep)
- find-billy
- inkscape-extensions.textext
- gnss-sdr
- hugin
- herwig
- gnuradioPackages.bladeRF
- indi-3rdparty.indi-gige
- krita-unwrapped
- labplot
- lib2geom
- libccp4
- cinnamon
- digikam
- lyra-cursors
- mate-panel-with-applets
- gnuradioMinimal
- mate-utils
- mandelbulber
- mosflm
- guvcview
- ne
- nest
- krita
- krita-plugin-gmic
- nco
- nnpdf (python314Packages.nnpdf)
- nest-mpi
- ns-3
- cinnamon-screensaver
- kube-diagrams
- ocamlPackages.gsl (ocamlPackages_latest.gsl)
- gnuradio
- kstars
- cinnamon-gsettings-overrides
- octavePackages.gsl
- octavePackages.geometry
- ipe
- gqrx-portaudio
- numix-cursor-theme
- octopus
- asymptote
- perlPackages.PDL (perl5Packages.PDL)
- orpie
- pnfft
- pspp
- pdftowrite
- gnuradioPackages.osmosdr
- gnuradioPackages.gr-difi
- hackneyed
- openmolcas
- inspectrum
- python313Packages.cvxopt
- ocamlPackages.biotk (ocamlPackages_latest.biotk)
- ocamlPackages.phylogenetics (ocamlPackages_latest.phylogenetics)
- octavePackages.mapping
- go-away
- gr-dect2
- python313Packages.nnpdf
- python313Packages.nest
- python313Packages.control
- kdePackages.calligra
- python313Packages.pyslim
- python313Packages.diagrams
- kdePackages.step
- python313Packages.viennarna
- python313Packages.msprime
- python313Packages.root
- python313Packages.picos
- python313Packages.sirius
- python314Packages.cvxopt
- python314Packages.control
- python314Packages.diagrams
- python313Packages.hepdata-converter
- python314Packages.hepdata-converter
- python314Packages.msprime
- python314Packages.nest
- python314Packages.osc-diagram
- python314Packages.osqp
- python314Packages.pepit
- python314Packages.picos
- python314Packages.pyslim
- python313Packages.rivet
- python314Packages.cvxpy
- python313Packages.cvxpy
- nuweb
- python313Packages.osqp
- python314Packages.root
- viennarna (python314Packages.viennarna)
- python314Packages.sirius
- python314Packages.qutip
- python314Packages.qpsolvers
- qradiolink
- python313Packages.qutip
- opentx
- material-cursors
- apostrophe
- qstopmotion
- s7
- rivet (python314Packages.rivet)
- python313Packages.pepit
- root
- python314Packages.mim-solvers
- sbclPackages.gsll
- mmixware
- python313Packages.qpsolvers
- scipopt-gcg
- sirius
- stellarsolver
- jasp-desktop
- siril
- klipper-flash
- tests.texlive.dvisvgm
- stellarium
- luksmeta
- python314Packages.jaxopt
- tests.texlive.shebangs
- python313Packages.mim-solvers
- texliveMedium
- klipper-firmware
- tinygo
- treemix
- tang
- vimix-cursors
- volantes-cursors
- python314Packages.scikit-survival
- wpa_supplicant_gui
- xsnow
- thepeg
- yoda-with-root
- xfitter
- python313Packages.scikit-survival
- xyce
- python313Packages.jaxopt
- python314Packages.evosax
- python313Packages.osc-diagram
- bluespec
- qgis-ltr
- trunk-recorder
- qgis
- python314Packages.brax
- immersed
- python313Packages.brax
- ravedude
- tests.texlive.dvipng.basic
- python313Packages.evosax
- qmk
- convertx
- zettlr
- themechanger
- haskellPackages.reanimate
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.hyphen-base
- yosys-bluespec
- texliveFull
- tests.texlive.binaries
- tests.texlive.allLanguages.luatex
- texliveFullWithDocs

---

Error logs: `x86_64-linux`

python313Packages.casatools
<pre>  File &quot;/nix/store/5sc37b80bhgf3dlzaqwx7wlnwmflvblq-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/5sc37b80bhgf3dlzaqwx7wlnwmflvblq-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 341, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/5sc37b80bhgf3dlzaqwx7wlnwmflvblq-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/5sc37b80bhgf3dlzaqwx7wlnwmflvblq-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1020, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 89, in run
  File &quot;&lt;string&gt;&quot;, line 208, in build_extension
  File &quot;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/subprocess.py&quot;, line 420, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;]&#x27; returned non-zero exit status 2.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.pygsl
<pre>      |                  ^~~~~~~~~~~~~~~~
_callback_swig_generated.c: In function ‘_wrap_gsl_fit_mul’:
_callback_swig_generated.c:16623:18: warning: variable ‘_PyVectorLengthy’ set but not used [-Wunused-but-set-variable=]
16623 |   size_t         _PyVectorLengthy   = 0;
      |                  ^~~~~~~~~~~~~~~~
_callback_swig_generated.c: In function ‘_wrap_gsl_fit_wmul’:
_callback_swig_generated.c:16742:18: warning: variable ‘_PyVectorLengthy’ set but not used [-Wunused-but-set-variable=]
16742 |   size_t         _PyVectorLengthy   = 0;
      |                  ^~~~~~~~~~~~~~~~
_callback_swig_generated.c:16738:18: warning: variable ‘_PyVectorLengthw’ set but not used [-Wunused-but-set-variable=]
16738 |   size_t         _PyVectorLengthw   = 0;
      |                  ^~~~~~~~~~~~~~~~
_callback_swig_generated.c: In function ‘SWIG_mod_exec’:
_callback_swig_generated.c:17907:17: warning: variable ‘metatype’ set but not used [-Wunused-but-set-variable=]
17907 |   PyTypeObject *metatype;
      |                 ^~~~~~~~
ninja: build stopped: subcommand failed.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.casatools
<pre>  File &quot;/nix/store/2zcq30dii1s2z0amn17ybd4wvybh7w8k-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/2zcq30dii1s2z0amn17ybd4wvybh7w8k-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/cmd.py&quot;, line 341, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2zcq30dii1s2z0amn17ybd4wvybh7w8k-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2zcq30dii1s2z0amn17ybd4wvybh7w8k-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py&quot;, line 1020, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 89, in run
  File &quot;&lt;string&gt;&quot;, line 208, in build_extension
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 420, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;]&#x27; returned non-zero exit status 2.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pygsl
<pre> 1179 |      DEBUG_MESS(4, &quot;Built Matrix. Object @ %p with refcount %ld!&quot;, (void *) array_n, PyGSL_PY_ARRAY_GET_REFCNT(array_n));
      |      ^~~~~~~~~~
../src/rng/rng_multinomial.ic: In function ‘PyGSL_rng_multinomial_hand’:
../Include/pygsl/utils.h:48:9: warning: format ‘%ld’ expects argument of type ‘long int’, but argument 7 has type ‘uint32_t’ {aka ‘unsigned int’} [-Wformat=]
   48 |         &quot;In Function %s from File %s at line %d &quot;  mess      &quot;\n&quot; ,  \
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/rng/rng_multinomial.ic:40:6: note: in expansion of macro ‘DEBUG_MESS’
   40 |      DEBUG_MESS(4, &quot;Built Matrix object @ %p with refcount %ld dims = [%ld, %ld], dim= %ld, k = %ld&quot;,
      |      ^~~~~~~~~~
../Include/pygsl/rng.h: At top level:
../Include/pygsl/rng.h:46:12: warning: ‘_import_pygsl_rng’ defined but not used [-Wunused-function]
   46 | static int _import_pygsl_rng(const char * filename, const char *func_name, const int lineno)
      |            ^~~~~~~~~~~~~~~~~

[62/84] Compiling C object _odeiv2.cpython-314-x86_64-linux-gnu.so.p/meson-generated_.._odeiv2_swig_generated.c.o
[63/84] Compiling C object _interpolation2d_wrap.cpython-314-x86_64-linux-gnu.so.p/meson-generated_.._interpolation2d_wrap_swig_generated.c.o
ninja: build stopped: subcommand failed.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

snd
<pre>gcc -c -DSCRIPTS_DIR=\&quot;/nix/store/hnjppishjr27r4d3x7v96jcin3lv3949-snd-26.6/share/snd\&quot;  -O2 -I. -g -O2  -I/nix/store/sanrvh6jb9i96pcc53v0fpgb5j1yp1vk-gsl-2.9-dev/include   -I/nix/store/a4gn1j311b4fm9s65szldavpknj6am20-fftw-double-3.3.11-dev/include snd-ladspa.c
gcc -c -DSCRIPTS_DIR=\&quot;/nix/store/hnjppishjr27r4d3x7v96jcin3lv3949-snd-26.6/share/snd\&quot;  -O2 -I. -g -O2  -I/nix/store/sanrvh6jb9i96pcc53v0fpgb5j1yp1vk-gsl-2.9-dev/include   -I/nix/store/a4gn1j311b4fm9s65szldavpknj6am20-fftw-double-3.3.11-dev/include snd-kbd.c
gcc -c -DSCRIPTS_DIR=\&quot;/nix/store/hnjppishjr27r4d3x7v96jcin3lv3949-snd-26.6/share/snd\&quot;  -O2 -I. -g -O2  -I/nix/store/sanrvh6jb9i96pcc53v0fpgb5j1yp1vk-gsl-2.9-dev/include   -I/nix/store/a4gn1j311b4fm9s65szldavpknj6am20-fftw-double-3.3.11-dev/include snd-sig.c
make: *** [makefile:56: clm.o] Error 1
make: *** Waiting for unfinished jobs....
snd-sig.c: In function &#x27;scale_and_src&#x27;:
snd-sig.c:3189:27: warning: argument 1 range [18446744071562067969, 18446744073709551615] exceeds maximum object size 9223372036854775807 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Walloc-size-larger-than_003d-Walloc-size-larger-than=8;;]
 3189 |       sgens = (mus_any **)calloc(chans, sizeof(mus_any *));
      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from snd.h:14,
                 from snd-sig.c:1:
/nix/store/7669nqi1z4wx0srfysq2zfwbk99rz7m4-glibc-2.44-57-dev/include/stdlib.h:679:14: note: in a call to allocation function &#x27;calloc&#x27; declared here
  679 | extern void *calloc (size_t __nmemb, size_t __size)
      |              ^~~~~~
snd-sig.c:3190:38: warning: argument 1 range [18446744071562067969, 18446744073709551615] exceeds maximum object size 9223372036854775807 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Walloc-size-larger-than_003d-Walloc-size-larger-than=8;;]
 3190 |       sdata = (scale_and_src_data **)calloc(chans, sizeof(scale_and_src_data *));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7669nqi1z4wx0srfysq2zfwbk99rz7m4-glibc-2.44-57-dev/include/stdlib.h:679:14: note: in a call to allocation function &#x27;calloc&#x27; declared here
  679 | extern void *calloc (size_t __nmemb, size_t __size)
      |              ^~~~~~</pre>

xyce-parallel
<pre>SENS/sensCapTrapAdjNewFD.........................................passed[sh]      (Time:  10s =   9.44cs +   0vs) Tests in Queue: 13, Active Jobs: 3
SAMPLING/truncatedNormalMC.......................................passed[sh]      (Time:  21s =  21.70cs +   0vs) Tests in Queue: 12, Active Jobs: 3
SAMPLING/twoParamsNormalCorrelated...............................passed[sh]      (Time:   5s =   2.21cs +   0vs) Tests in Queue: 11, Active Jobs: 3
EMBEDDED/truncatedNormalLHS......................................passed[sh]      (Time:  13s =  13.36cs +   0vs) Tests in Queue: 10, Active Jobs: 3
SENS/sensCapTrapAdjOrder1........................................passed[sh]      (Time:  11s =  11.40cs +   0vs) Tests in Queue: 9, Active Jobs: 3
SAMPLING/twoParamsNormalCorrelatedLHS............................passed[sh]      (Time:   5s =   2.00cs +   0vs) Tests in Queue: 8, Active Jobs: 3
Output/MPDE/mpde-tecplot.........................................passed[sh]      (Time: 104s =  93.11cs +   0vs) Tests in Queue: 8, Active Jobs: 2
SENS/sensCapTrapOrder1...........................................passed[sh]      (Time:   5s =   5.68cs +   0vs) Tests in Queue: 8, Active Jobs: 1
SENS/sensCapTrapOrder2...........................................passed[sh]      (Time:   3s =   3.55cs +   0vs) Tests in Queue: 7, Active Jobs: 1
SENS/transLineStepDataGlobalPar..................................passed[sh]      (Time:   3s =   4.16cs +   0vs) Tests in Queue: 6, Active Jobs: 1
EMBEDDED/truncatedNormalMC.......................................passed[sh]      (Time:  12s =  21.12cs +   0vs) Tests in Queue: 5, Active Jobs: 1
SENS/twoObj......................................................passed[sh]      (Time:   4s =   3.38cs +   0vs) Tests in Queue: 4, Active Jobs: 1
EMBEDDED/twoParamsNormalCorrelated...............................passed[sh]      (Time:   4s =   2.99cs +   0vs) Tests in Queue: 3, Active Jobs: 1
SENS/unsupportedFormat...........................................passed[sh]      (Time:   2s =   1.81cs +   0vs) Tests in Queue: 2, Active Jobs: 1
SENS/unsupportedRawFormat........................................passed[sh]      (Time:   2s =   1.68cs +   0vs) Tests in Queue: 1, Active Jobs: 1
EMBEDDED/twoParamsNormalCorrelatedLHS............................passed[sh]      (Time:   5s =   3.06cs +   0vs) Tests in Queue: 0, Active Jobs: 1
SENS/vsrcSensTest................................................passed[sh]      (Time:   2s =   1.51cs +   0vs) Tests in Queue: 0, Active Jobs: 0
All Test runs complete - Warning 1 Tests FAILED
                                 28 Tests EXITED WITH ERROR
Total testing time: 139.2m (wall), 26330s (user),  2023s (system)</pre>
