From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 10.3.0 -> 11.1.0
Date: Tue, 03 Mar 2026 17:27:19 +0000
Message-ID: <495669.c3992511468@nixpkgs.nixlore.dev>
In-Reply-To: <495669@nixpkgs.nixlore.dev>
References: <495669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495669#issuecomment-3992511468
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495669`
Commit: `9f81d1903150e3e98e9f015cbc8a97cb45a249e0`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- minc_widgets
- octavePackages.audio
- octavePackages.zeromq
- openems
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist

  :white_check_mark: 58 packages built:

- gama
- jupyter-all
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.arduino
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
- vpv

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- minc_widgets
- octavePackages.audio
- octavePackages.zeromq
- openems
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist

  :white_check_mark: 58 packages built:

- gama
- jupyter-all
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.arduino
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
- vpv

---
### `x86_64-darwin`

  :x: 54 packages failed to build:

- gama
- jupyter-all
- octave
- octave-kernel.launcher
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

---
### `aarch64-darwin`

  :x: 54 packages failed to build:

- gama
- jupyter-all
- octave
- octave-kernel.launcher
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

---

Error logs: `x86_64-linux`

octavePackages.audio
<pre>  102 | count(_ExecutionPolicy&amp;&amp; __exec, _ForwardIterator __first, _ForwardIterator __last, const _Tp&amp; __value);
      | ^~~~~
make: *** [Makefile:14: midi_object.o] Error 1
make: *** Waiting for unfinished jobs....
make: Entering directory &#x27;/nix/store/2bhnhzwjvr120b3j8d9n5s3mm68pza21-octave-11.1.0-audio-2.0.5/audio-2.0.5/src&#x27;
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c mididevinfo.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c mididevice.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midi.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midi_object.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midisend.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midirecv.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midistat.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midiflush.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
make: Leaving directory &#x27;/nix/store/2bhnhzwjvr120b3j8d9n5s3mm68pza21-octave-11.1.0-audio-2.0.5/audio-2.0.5/src&#x27;

error: pkg: error running &#x27;make&#x27; for the audio package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>

octavePackages.zeromq
<pre>  102 | count(_ExecutionPolicy&amp;&amp; __exec, _ForwardIterator __first, _ForwardIterator __last, const _Tp&amp; __value);
      | ^~~~~
make: *** [Makefile:22: socket_class.o] Error 1
make: *** Waiting for unfinished jobs....
make: Entering directory &#x27;/nix/store/kdq33cr4bqh7ysaq11cknbfsxdr796xl-octave-11.1.0-zeromq-1.5.5/zeromq-1.5.5/src&#x27;
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c socket_class.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c bind.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c close.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c connect.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c disconnect.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c errno.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c getsockopt.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c globals.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
make: Leaving directory &#x27;/nix/store/kdq33cr4bqh7ysaq11cknbfsxdr796xl-octave-11.1.0-zeromq-1.5.5/zeromq-1.5.5/src&#x27;

error: pkg: error running &#x27;make&#x27; for the zeromq package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>

---

Error logs: `aarch64-linux`

octavePackages.audio
<pre>make: *** [Makefile:14: midi_object.o] Error 1
make: *** Waiting for unfinished jobs....
make: Entering directory &#x27;/nix/store/s1g0l9balc332nkbzywb7zinhxy8lifi-octave-11.1.0-audio-2.0.5/audio-2.0.5/src&#x27;
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c mididevinfo.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c mididevice.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c midi.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c midi_object.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c midisend.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c midirecv.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c midistat.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c midiflush.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c midicallback.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/480qspzgidz8d67fm675abxd9vh3fsml-octave-11.1.0/bin/mkoctfile-11.1.0 -c pkglock.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/g29g5cwhjqk72zlc9m9ps0p9afldsyjb-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
make: Leaving directory &#x27;/nix/store/s1g0l9balc332nkbzywb7zinhxy8lifi-octave-11.1.0-audio-2.0.5/audio-2.0.5/src&#x27;

error: pkg: error running &#x27;make&#x27; for the audio package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>

octavePackages.zeromq
<pre>Extracting tests from poll.cc ...
Extracting tests from send.cc ...
Extracting tests from setsockopt.cc ...
Extracting tests from socket.cc ...
Extracting tests from unbind.cc ...
Extracting tests from version.cc ...
Extracting tests from properties.cc ...
Extracting tests from zeromq.cc ...
Extracting tests from has.cc ...
Extracting tests from z85_encode.cc ...
Extracting tests from z85_decode.cc ...
Extracting tests from curve_keypair.cc ...
Extracting tests from curve_public.cc ...
make: Leaving directory &#x27;/nix/store/4zlnf62drc26lvy1ajnpdcw32w59y0xl-octave-11.1.0-zeromq-1.5.5/zeromq-1.5.5/src&#x27;

error: pkg: error running &#x27;make&#x27; for the zeromq package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>

---

Error logs: `x86_64-darwin`

octave
<pre>  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[3]: *** [Makefile:5733: libgnu_la-openat-die.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
  GEN      liboctave/operators/mx-ui8nda-nda.h
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-88615-1498998975/octave-11.1.0/libgnu&#x27;
make[2]: *** [Makefile:6925: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-88615-1498998975/octave-11.1.0/libgnu&#x27;
make[1]: *** [Makefile:4078: all] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-88615-1498998975/octave-11.1.0/libgnu&#x27;
make: *** [Makefile:32037: libgnu/libgnu.la] Error 2
make: *** Waiting for unfinished jobs....
  GEN      liboctave/operators/mx-nda-i16nda.h</pre>

octaveFull
<pre>      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[3]: *** [Makefile:5733: libgnu_la-openat-die.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
  GEN      liboctave/operators/mx-ui16nda-nda.h
  GEN      liboctave/operators/mx-nda-i32nda.h
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-55179-3610940138/octave-11.1.0/libgnu&#x27;
make[2]: *** [Makefile:6925: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-55179-3610940138/octave-11.1.0/libgnu&#x27;
make[1]: *** [Makefile:4078: all] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-55179-3610940138/octave-11.1.0/libgnu&#x27;
make: *** [Makefile:32037: libgnu/libgnu.la] Error 2
make: *** Waiting for unfinished jobs....
  GEN      liboctave/operators/mx-i32nda-nda.h</pre>

---

Error logs: `aarch64-darwin`

octave
<pre>  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[3]: *** [Makefile:5733: libgnu_la-openat-die.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
  GEN      liboctave/operators/mx-nda-i16nda.h
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-32570-670003654/octave-11.1.0/libgnu&#x27;
make[2]: *** [Makefile:6925: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-32570-670003654/octave-11.1.0/libgnu&#x27;
make[1]: *** [Makefile:4078: all] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-32570-670003654/octave-11.1.0/libgnu&#x27;
  GEN      liboctave/operators/mx-i16nda-nda.h
make: *** [Makefile:32037: libgnu/libgnu.la] Error 2
make: *** Waiting for unfinished jobs....</pre>

octaveFull
<pre>      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[3]: *** [Makefile:5733: libgnu_la-openat-die.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
  GEN      liboctave/operators/mx-ui8nda-nda.h
  GEN      liboctave/operators/mx-nda-i16nda.h
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-78779-1551764952/octave-11.1.0/libgnu&#x27;
make[2]: *** [Makefile:6925: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-78779-1551764952/octave-11.1.0/libgnu&#x27;
make[1]: *** [Makefile:4078: all] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-78779-1551764952/octave-11.1.0/libgnu&#x27;
make: *** [Makefile:32037: libgnu/libgnu.la] Error 2
make: *** Waiting for unfinished jobs....
  GEN      liboctave/operators/mx-i16nda-nda.h</pre>
