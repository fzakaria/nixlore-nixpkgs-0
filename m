From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: 1.2.70 -> 1.2.72
Date: Mon, 08 Dec 2025 15:59:55 +0000
Message-ID: <467531.c3627700076@nixpkgs.nixlore.dev>
In-Reply-To: <467531@nixpkgs.nixlore.dev>
References: <467531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467531#issuecomment-3627700076
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467531`
Commit: `e14841b8100af8364367673aa7e8d1c9e9397d03`

---
### `x86_64-linux`

  :fast_forward: 75 packages marked as broken and skipped:

- haskellPackages.Eternal10Seconds
- haskellPackages.Eternal10Seconds.data
- haskellPackages.Eternal10Seconds.doc
- haskellPackages.GlomeView
- haskellPackages.GlomeView.doc
- haskellPackages.HTicTacToe
- haskellPackages.HTicTacToe.data
- haskellPackages.HTicTacToe.doc
- haskellPackages.Level0
- haskellPackages.Level0.doc
- haskellPackages.SFont
- haskellPackages.SFont.doc
- haskellPackages.Sprig
- haskellPackages.Sprig.doc
- haskellPackages.TeaHS
- haskellPackages.TeaHS.doc
- haskellPackages.TimePiece
- haskellPackages.TimePiece.data
- haskellPackages.TimePiece.doc
- haskellPackages.TypeClass
- haskellPackages.TypeClass.data
- haskellPackages.TypeClass.doc
- haskellPackages.YACPong
- haskellPackages.YACPong.data
- haskellPackages.YACPong.doc
- haskellPackages.astrds
- haskellPackages.astrds.data
- haskellPackages.astrds.doc
- haskellPackages.breakout
- haskellPackages.breakout.doc
- haskellPackages.brians-brain
- haskellPackages.brians-brain.doc
- haskellPackages.cal3d-examples
- haskellPackages.cal3d-examples.data
- haskellPackages.cal3d-examples.doc
- haskellPackages.fallingblocks
- haskellPackages.fallingblocks.data
- haskellPackages.fallingblocks.doc
- haskellPackages.ffmpeg-tutorials
- haskellPackages.ffmpeg-tutorials.doc
- haskellPackages.freekick2
- haskellPackages.freekick2.data
- haskellPackages.freekick2.doc
- haskellPackages.gemstone
- haskellPackages.gemstone.doc
- haskellPackages.gridland
- haskellPackages.gridland.doc
- haskellPackages.haskanoid
- haskellPackages.haskanoid.data
- haskellPackages.haskanoid.doc
- haskellPackages.haskgame
- haskellPackages.haskgame.doc
- haskellPackages.hbeat
- haskellPackages.hbeat.doc
- haskellPackages.htzaar
- haskellPackages.htzaar.doc
- haskellPackages.keera-posture
- haskellPackages.keera-posture.data
- haskellPackages.keera-posture.doc
- haskellPackages.lui
- haskellPackages.lui.doc
- haskellPackages.pang-a-lambda
- haskellPackages.pang-a-lambda.data
- haskellPackages.pang-a-lambda.doc
- haskellPackages.phraskell
- haskellPackages.phraskell.doc
- haskellPackages.reactive-banana-sdl
- haskellPackages.reactive-banana-sdl.doc
- haskellPackages.reactive-thread
- haskellPackages.reactive-thread.doc
- haskellPackages.starrover2
- haskellPackages.starrover2.data
- haskellPackages.starrover2.doc
- haskellPackages.tidal-vis
- haskellPackages.tidal-vis.doc

  :x: 25 packages failed to build:

- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-fortress-packages.dwarf-fortress_0_47_05
- frozen-bubble
- frozen-bubble.devdoc
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perl540Packages.SDL
- perl540Packages.SDL.devdoc
- sbclPackages.asteroids
- sbclPackages.glaw-sdl
- sbclPackages.lispbuilder-opengl-examples
- sbclPackages.lispbuilder-sdl-gfx
- sbclPackages.lispbuilder-sdl-gfx-cffi
- sbclPackages.lispbuilder-sdl-gfx-examples
- sbclPackages.lispbuilder-sdl-image
- sbclPackages.lispbuilder-sdl-image-cffi
- sbclPackages.lispbuilder-sdl-image-examples
- sbclPackages.lispbuilder-sdl-mixer
- sbclPackages.lispbuilder-sdl-mixer-cffi
- sbclPackages.lispbuilder-sdl-mixer-examples
- sbclPackages.lispbuilder-sdl-ttf
- sbclPackages.lispbuilder-sdl-ttf-cffi
- sbclPackages.lispbuilder-sdl-ttf-examples
- speed_dreams
- vessel

  :white_check_mark: 199 packages built:

- SDL
- SDL_Pango
- SDL_gfx
- SDL_image
- SDL_image.dev
- SDL_mixer
- SDL_mixer.dev
- SDL_net
- SDL_sound
- SDL_stretch
- SDL_ttf
- agg
- airstrike
- andyetitmoves
- armagetronad
- asap
- asap.dev
- asc
- atari800
- ataripp
- azimuth
- ballerburg
- barrage
- blackvoxel
- bloodspilot-client
- bottles
- caprice32
- cgterm
- cheesecutter
- chickenPackages_5.chickenEggs.sdl-base
- crrcsim
- curseofwar-sdl
- cuyo
- desmume
- dgen-sdl
- directfb
- dosbox
- egoboo
- fim
- fish-fillets-ng
- flightgear
- freedroid
- freedroidrpg
- freewheeling
- fuse-emulator
- gav
- gl117
- globulation2
- gltron
- gmu
- gnss-sdr
- gnu-smalltalk
- gnujump
- gnuradio
- gnuradioMinimal
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- goattracker
- goattracker-stereo
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- grafx2
- grafx2.man
- gravit
- hase
- haskellPackages.SDL
- haskellPackages.SDL-gfx
- haskellPackages.SDL-gfx.data
- haskellPackages.SDL-gfx.doc
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- haskellPackages.SDL-mixer
- haskellPackages.SDL-mixer.data
- haskellPackages.SDL-mixer.doc
- haskellPackages.SDL-mpeg
- haskellPackages.SDL-mpeg.data
- haskellPackages.SDL-mpeg.doc
- haskellPackages.SDL-ttf
- haskellPackages.SDL-ttf.data
- haskellPackages.SDL-ttf.doc
- haskellPackages.SDL.data
- haskellPackages.SDL.doc
- haskellPackages.bindings-directfb
- haskellPackages.bindings-directfb.doc
- haskellPackages.elerea-sdl
- haskellPackages.elerea-sdl.doc
- hex-a-hop
- hheretic
- hhexen
- hivelytracker
- hyperrogue
- inspectrum
- jack_oscrolloscope
- katawa-shoujo
- keen4
- kobodeluxe
- lbreakout2
- libagar
- libagar.devdoc
- libagar_test
- libnsfb
- liquidwar
- lmms
- lutris
- lutris-free
- matrix-brandy
- meritous
- meterbridge
- mjpegtoolsFull
- mjpegtoolsFull.lib
- netsurf-browser
- nexuiz
- nixpkgs-manual
- njam
- onscripter
- open-watcom-v2
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- open-watcom-v2-unwrapped
- openboard
- openlierox
- opentx
- openxcom
- perl538Packages.AlienSDL
- perl538Packages.AlienSDL.devdoc
- perl540Packages.AlienSDL
- perl540Packages.AlienSDL.devdoc
- plib
- pokerth
- pokerth-server
- powermanga
- pterm
- qodem
- qradiolink
- quakespasm
- quantumminigolf
- rili
- rott
- rott-shareware
- rrootage
- sbclPackages.cl-tetris3d
- sbclPackages.lispbuilder-sdl
- sbclPackages.lispbuilder-sdl-base
- sbclPackages.lispbuilder-sdl-cffi
- sbclPackages.lispbuilder-sdl-cl-vectors
- sbclPackages.lispbuilder-sdl-cl-vectors-examples
- sbclPackages.lispbuilder-sdl-examples
- sbclPackages.lispbuilder-sdl-vecto
- sbclPackages.lispbuilder-sdl-vecto-examples
- scorched3d
- sfxr
- sfxr-qt
- simgear
- simutrans
- simutrans_binaries
- smpeg
- smpeg.dev
- soi
- soundtracker
- sparrow3d
- sparrow3d.dev
- stardust
- synaesthesia
- t4kcommon
- tecnoballz
- teetertorture
- tiny8086
- tinyemu
- titanion
- torcs
- torus-trooper
- trunk-recorder
- tumiki-fighters
- tuxtype
- ufoai
- uhexen2
- ultimatestunts
- unscii
- unscii.extra
- urbanterror
- vice
- vix
- vp
- vp.man
- xpilot-ng
- xwax
- zandronum
- zandronum-server
- zatackax
- zaz
- zod
- zsnes
- zsnes2

---

Error logs: `x86_64-linux`

perl538Packages.SDL
<pre>
t/ttf_font.t .................... ok

Test Summary Report
-------------------
t/core.t                      (Wstat: 256 (exited 1) Tests: 28 Failed: 1)
  Failed test:  20
  TODO passed:   21-22, 27
  Non-zero exit status: 1
t/core_multi.t                (Wstat: 0 Tests: 4 Failed: 0)
  TODO passed:   3
t/core_timer.t                (Wstat: 0 Tests: 6 Failed: 0)
  TODO passed:   6
t/core_video.t                (Wstat: 0 Tests: 110 Failed: 0)
  TODO passed:   57, 59
t/gfx_imagefilter.t           (Wstat: 0 Tests: 8 Failed: 0)
  TODO passed:   7
Files=58, Tests=3833, 166 wallclock secs ( 0.24 usr  0.09 sys + 57.27 cusr  2.72 csys = 60.32 CPU)
Result: FAIL
Failed 1/58 test programs. 1/3833 subtests failed.</pre>

perl540Packages.SDL
<pre>
t/ttf_font.t .................... ok

Test Summary Report
-------------------
t/core.t                      (Wstat: 256 (exited 1) Tests: 28 Failed: 1)
  Failed test:  20
  TODO passed:   21-22, 27
  Non-zero exit status: 1
t/core_multi.t                (Wstat: 0 Tests: 4 Failed: 0)
  TODO passed:   3
t/core_timer.t                (Wstat: 0 Tests: 6 Failed: 0)
  TODO passed:   6
t/core_video.t                (Wstat: 0 Tests: 110 Failed: 0)
  TODO passed:   57, 59
t/gfx_imagefilter.t           (Wstat: 0 Tests: 8 Failed: 0)
  TODO passed:   7
Files=58, Tests=3833, 163 wallclock secs ( 0.23 usr  0.09 sys + 29.36 cusr  2.62 csys = 32.30 CPU)
Result: FAIL
Failed 1/58 test programs. 1/3833 subtests failed.</pre>

sbclPackages.lispbuilder-sdl-gfx-cffi
<pre>distribution for more information.
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* T
* LOAD-SYSTEMS
* WARNING: redefining LISPBUILDER-SDL-BASE::READ-PIXEL in DEFUN
; compiling file &quot;/nix/store/93alkxwz1rkg8m8qz250z53m3whqbv01-source/lispbuilder-sdl-gfx/cffi/package.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/lispbuilder-sdl-gfx/cffi/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.004
; compiling file &quot;/nix/store/93alkxwz1rkg8m8qz250z53m3whqbv01-source/lispbuilder-sdl-gfx/cffi/library.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/lispbuilder-sdl-gfx/cffi/library-tmpAAURSO1.fasl
; compilation finished in 0:00:00.001
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: Unable to load any of the alternatives:
   (&quot;libSDL_gfx&quot; &quot;libSDL_gfx.so&quot; &quot;libSDL_gfx.so.4&quot; &quot;libSDL_gfx.so.5&quot;
    &quot;libSDL_gfx.so.13&quot; &quot;libSDL_gfx.so.13.0.0&quot;)</pre>

sbclPackages.lispbuilder-sdl-image-cffi
<pre>BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* T
* LOAD-SYSTEMS
* WARNING: redefining LISPBUILDER-SDL-BASE::READ-PIXEL in DEFUN
; compiling file &quot;/nix/store/93alkxwz1rkg8m8qz250z53m3whqbv01-source/lispbuilder-sdl-image/cffi/package.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/lispbuilder-sdl-image/cffi/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.003
; compiling file &quot;/nix/store/93alkxwz1rkg8m8qz250z53m3whqbv01-source/lispbuilder-sdl-image/cffi/library.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/lispbuilder-sdl-image/cffi/library-tmpAAURSO1.fasl
; compilation finished in 0:00:00.001
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: Unable to load any of the alternatives:
   (&quot;libSDL_image-1.2.so.0&quot; &quot;libSDL_image1.2&quot; &quot;libSDL_image.so&quot;)</pre>

sbclPackages.lispbuilder-sdl-mixer-cffi
<pre>distribution for more information.
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* T
* LOAD-SYSTEMS
* WARNING: redefining LISPBUILDER-SDL-BASE::READ-PIXEL in DEFUN
; compiling file &quot;/nix/store/93alkxwz1rkg8m8qz250z53m3whqbv01-source/lispbuilder-sdl-mixer/cffi/package.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/lispbuilder-sdl-mixer/cffi/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.004
; compiling file &quot;/nix/store/93alkxwz1rkg8m8qz250z53m3whqbv01-source/lispbuilder-sdl-mixer/cffi/library.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/lispbuilder-sdl-mixer/cffi/library-tmpAAURSO1.fasl
; compilation finished in 0:00:00.004
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: Unable to load any of the alternatives:
   (&quot;libSDL_mixer&quot; &quot;libSDL_mixer.so&quot; &quot;libSDL_mixer-1.2.so&quot;
    &quot;libSDL_mixer-1.2.so.0&quot;)</pre>

sbclPackages.lispbuilder-sdl-ttf-cffi
<pre>BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* #&lt;PACKAGE &quot;NIX-CL-USER&quot;&gt;
* T
* LOAD-SYSTEMS
* WARNING: redefining LISPBUILDER-SDL-BASE::READ-PIXEL in DEFUN
; compiling file &quot;/nix/store/93alkxwz1rkg8m8qz250z53m3whqbv01-source/lispbuilder-sdl-ttf/cffi/package.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/lispbuilder-sdl-ttf/cffi/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.003
; compiling file &quot;/nix/store/93alkxwz1rkg8m8qz250z53m3whqbv01-source/lispbuilder-sdl-ttf/cffi/library.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/lispbuilder-sdl-ttf/cffi/library-tmpAAURSO1.fasl
; compilation finished in 0:00:00.002
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: Unable to load any of the alternatives:
   (&quot;libSDL_ttf&quot; &quot;libSDL_ttf2.0&quot; &quot;libSDL_ttf-2.0.so.0&quot;)</pre>

speed_dreams
<pre>setting SOURCE_DATE_EPOCH to timestamp 1678571148 of file &quot;./src/tools/xmlversion/main.cpp&quot;
unpackPhase completed in 34 seconds
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/share/doc/speed-dreams-2 -DCMAKE_INSTALL_INFODIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786/lib -DCMAKE_STRIP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/0lk0czsf73rsr5520ymqs4rx6zyka6a9-speed-dreams-2.3.0-r8786 -DCMAKE_SKIP_BUILD_RPATH=ON
CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
