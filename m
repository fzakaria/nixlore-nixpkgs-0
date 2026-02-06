From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: 1.2.72 -> 1.2.74
Date: Fri, 06 Feb 2026 01:07:40 +0000
Message-ID: <487085.c3857243797@nixpkgs.nixlore.dev>
In-Reply-To: <487085@nixpkgs.nixlore.dev>
References: <487085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487085#issuecomment-3857243797
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487085`
Commit: [`7b87e8f9432e3e6e94dc673d5c6c4b8bf7376c74`](https://github.com/NixOS/nixpkgs/commit/7b87e8f9432e3e6e94dc673d5c6c4b8bf7376c74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b87e8f9432e3e6e94dc673d5c6c4b8bf7376c74..pull/487085/head))
Merge: [`3b271a4bd067e156020b3d77be8e7a0c6930df1b`](https://github.com/NixOS/nixpkgs/commit/3b271a4bd067e156020b3d77be8e7a0c6930df1b)

Logs: https://github.com/marcin-serwin/nixpkgs-review-gha/actions/runs/21725058094

---
### `x86_64-linux`

  :x: 37 packages failed to build:

- barrage
- caprice32
- freedroid
- frozen-bubble
- frozen-bubble.devdoc
- gmu
- gnss-sdr
- gnu-smalltalk
- gnujump
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- libagar
- libagar.devdoc
- libagar_test
- meritous
- nexuiz
- perlPackages.SDL (perl5Packages.SDL)
- perlPackages.SDL.devdoc (perl5Packages.SDL.devdoc)
- qradiolink
- rott
- rott-shareware
- rrootage
- soundtracker
- t4kcommon
- trunk-recorder
- tuxtype
- uhexen2
- vessel
- vp
- vp.man

  :white_check_mark: 156 packages built:

- SDL (SDL_compat)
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
- blackvoxel
- bloodspilot-client
- bottles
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
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-fortress-packages.dwarf-fortress_0_47_05
- egoboo
- fim
- fish-fillets-ng
- freedroidrpg
- freewheeling
- fuse-emulator
- gav
- gl117
- globulation2
- gltron
- gnuradioMinimal
- gnuradioMinimal.man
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
- libnsfb
- liquidwar
- lmms
- lutris
- lutris-free
- matrix-brandy
- meterbridge
- mjpegtoolsFull
- mjpegtoolsFull.lib
- netsurf-browser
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
- perlPackages.AlienSDL (perl5Packages.AlienSDL)
- perlPackages.AlienSDL.devdoc (perl5Packages.AlienSDL.devdoc)
- plib
- pokerth
- pokerth-server
- powermanga
- pterm
- qodem
- quakespasm
- quantumminigolf
- scorched3d
- sfxr
- sfxr-qt
- simgear
- simutrans_binaries
- smpeg
- smpeg.dev
- soi
- sparrow3d
- sparrow3d.dev
- speed-dreams
- stardust
- synaesthesia
- tecnoballz
- teetertorture
- tiny8086
- tinyemu
- titanion
- torus-trooper
- tumiki-fighters
- ultimatestunts
- unscii
- unscii.extra
- urbanterror
- vice
- vix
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

barrage
<pre>main.c:541:25: error: too many arguments to function &#x27;refresh_screen&#x27;; expected 0, have 1
  541 |                         refresh_screen(screen);
      |                         ^~~~~~~~~~~~~~ ~~~~~~
main.c:251:6: note: declared here
  251 | void refresh_screen()
      |      ^~~~~~~~~~~~~~
main.c: In function &#x27;main_loop&#x27;:
main.c:638:17: error: too many arguments to function &#x27;refresh_screen&#x27;; expected 0, have 1
  638 |                 refresh_screen(screen);
      |                 ^~~~~~~~~~~~~~ ~~~~~~
main.c:251:6: note: declared here
  251 | void refresh_screen()
      |      ^~~~~~~~~~~~~~
make[3]: *** [Makefile:434: main.o] Error 1
make[3]: Leaving directory &#x27;/build/barrage-1.0.7/src&#x27;
make[2]: *** [Makefile:450: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/barrage-1.0.7/src&#x27;
make[1]: *** [Makefile:460: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/barrage-1.0.7&#x27;
make: *** [Makefile:357: all] Error 2</pre>

caprice32
<pre>src/cartridge.cpp:131:32: error: &#x27;chunkSize&#x27; was not declared in this scope; did you mean &#x27;chunkId&#x27;?
  131 |          } else if(chunkKept &lt; chunkSize) {
      |                                ^~~~~~~~~
      |                                chunkId
src/cartridge.cpp:138:10: error: &#x27;cartridgeOffset&#x27; was not declared in this scope; did you mean &#x27;cartridge_init&#x27;?
  138 |          cartridgeOffset += CARTRIDGE_PAGE_SIZE;
      |          ^~~~~~~~~~~~~~~
      |          cartridge_init
src/cartridge.cpp:138:29: error: &#x27;CARTRIDGE_PAGE_SIZE&#x27; was not declared in this scope
  138 |          cartridgeOffset += CARTRIDGE_PAGE_SIZE;
      |                             ^~~~~~~~~~~~~~~~~~~
src/cartridge.cpp:139:20: error: &#x27;chunkSize&#x27; was not declared in this scope; did you mean &#x27;chunkId&#x27;?
  139 |          offset += chunkSize;
      |                    ^~~~~~~~~
      |                    chunkId
src/cartridge.cpp:144:29: error: &#x27;cartridgeOffset&#x27; was not declared in this scope; did you mean &#x27;cartridge_init&#x27;?
  144 |    memset(&amp;pbCartridgeImage[cartridgeOffset], 0, CARTRIDGE_MAX_SIZE-cartridgeOffset);
      |                             ^~~~~~~~~~~~~~~
      |                             cartridge_init
make: *** [makefile:143: obj/linux/src/cartridge.o] Error 1</pre>

freedroid
<pre>build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash
make  all-recursive
make[1]: Entering directory &#x27;/build/source&#x27;
Making all in src
make[2]: Entering directory &#x27;/build/source/src&#x27;
gcc -DHAVE_CONFIG_H -I. -I..  -DLOCAL_DATADIR=\&quot;..\&quot;   -g -O2  -I/SDL -I/nix/store/74n5wca5xcxxqn6c0ygbyzq620ki817z-SDL_compat-1.2.74/include/SDL -I/nix/store/cij8c59rpd99wasybp9kqazx81v3i6bx-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -I/nix/store/l0hci4saddc5665za9vsbrcw5kcxlck1-SDL_gfx-2.0.27/include/SDL -I/nix/store/yvafxqp06x3waq071n9abap91k7pfh1k-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/74n5wca5xcxxqn6c0ygbyzq620ki817z-SDL_compat-1.2.74/include/SDL -I/nix/store/cij8c59rpd99wasybp9kqazx81v3i6bx-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -I/nix/store/l0hci4saddc5665za9vsbrcw5kcxlck1-SDL_gfx-2.0.27/include/SDL -I/nix/store/yvafxqp06x3waq071n9abap91k7pfh1k-SDL_mixer-1.2.12-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT  -DFD_DATADIR=&#x27;&quot;/nix/store/g4kycsnbwrdd7d9j2jm39i6wcqr0c9a9-freedroid-1.2.1/share/freedroid&quot;&#x27; -c -o freedroid-BFont.o `test -f &#x27;BFont.c&#x27; || echo &#x27;./&#x27;`BFont.c
In file included from proto.h:28,
                 from BFont.c:9:
struct.h:40:14: error: &#x27;bool&#x27; cannot be defined via &#x27;typedef&#x27;
   40 | typedef char bool;
      |              ^~~~
struct.h:40:14: note: &#x27;bool&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
struct.h:40:1: warning: useless type name in empty declaration
   40 | typedef char bool;
      | ^~~~~~~
make[2]: *** [Makefile:561: freedroid-BFont.o] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:462: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:360: all] Error 2</pre>

gmu
<pre>  100 |   return __builtin___strncpy_chk (__dest, __src, __len,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  101 |                                   __glibc_objsize (__dest));
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~
src/util.c: In function &#x27;get_file_matching_given_pattern_alloc&#x27;:
src/util.c:225:33: warning: &#x27;__builtin___strncpy_chk&#x27; output may be truncated copying between 0 and 255 bytes from a string of length 255 [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation8;;]
  225 |                                 strncpy(res_str+k, str_to_insert, copy_len);
      |                                 ^
Compiling log.o
All frontends have been built.
Compiling src/core.c
src/core.c:661:33: error: &#x27;bool&#x27; cannot be used here
  661 | static void set_gmu_running(int bool)
      |                                 ^~~~
src/core.c:661:33: note: &#x27;bool&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
src/core.c: In function &#x27;set_gmu_running&#x27;:
src/core.c:664:23: error: expected expression before &#x27;bool&#x27;
  664 |         gmu_running = bool;
      |                       ^~~~
make: *** [Makefile:125: core.o] Error 1</pre>

gnu-smalltalk
<pre>regex.c: In function &#x27;memcmp_translate&#x27;:
regex.c:4082:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
 4082 | memcmp_translate (s1, s2, len)
      | ^~~~~~~~~~~~~~~~
regex.c: In function &#x27;pre_copy_registers&#x27;:
regex.c:4098:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
 4098 | pre_copy_registers (regs1, regs2)
      | ^~~~~~~~~~~~~~~~~~
regex.c: In function &#x27;pre_free_registers&#x27;:
regex.c:4126:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
 4126 | pre_free_registers (regs)
      | ^~~~~~~~~~~~~~~~~~
/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash ../libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..     -g -O2 -Wall -Wdeclaration-after-statement -Wno-format -Wpointer-arith -Wno-pointer-sign -Wno-switch -Wwrite-strings -Wno-strict-aliasing -fno-gcse -fstrict-aliasing  -c -o strtoul.lo strtoul.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -g -O2 -Wall -Wdeclaration-after-statement -Wno-format -Wpointer-arith -Wno-pointer-sign -Wno-switch -Wwrite-strings -Wno-strict-aliasing -fno-gcse -fstrict-aliasing -c strtoul.c  -fPIC -DPIC -o .libs/strtoul.o
make[2]: *** [Makefile:490: regex.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/smalltalk-3.2.5/lib-src&#x27;
make[1]: *** [Makefile:963: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/smalltalk-3.2.5&#x27;
make: *** [Makefile:579: all] Error 2</pre>

gnujump
<pre>gcc -DLOCALEDIR=\&quot;/nix/store/p8qnijxhxh5p2v8wx53yp63waas2490q-gnujump-1.0.8/share/locale\&quot; -DHAVE_CONFIG_H -I. -I..     -g -O2 -I/SDL -I/nix/store/74n5wca5xcxxqn6c0ygbyzq620ki817z-SDL_compat-1.2.74/include/SDL -I/nix/store/cij8c59rpd99wasybp9kqazx81v3i6bx-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -I/nix/store/yvafxqp06x3waq071n9abap91k7pfh1k-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/74n5wca5xcxxqn6c0ygbyzq620ki817z-SDL_compat-1.2.74/include/SDL -I/nix/store/cij8c59rpd99wasybp9kqazx81v3i6bx-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -I/nix/store/yvafxqp06x3waq071n9abap91k7pfh1k-SDL_mixer-1.2.12-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -Wall   -g -DPREFIX=\&quot;/nix/store/p8qnijxhxh5p2v8wx53yp63waas2490q-gnujump-1.0.8\&quot; -DDATA_PREFIX=\&quot;/nix/store/p8qnijxhxh5p2v8wx53yp63waas2490q-gnujump-1.0.8/share\&quot; -c game.c
game.c:33:1: error: conflicting types for &#x27;freeGame&#x27;; have &#x27;void(game_t *)&#x27; {aka &#x27;void(struct game *)&#x27;}
   33 | freeGame (game_t * game)
      | ^~~~~~~~
In file included from game.c:22:
game.h:212:6: note: previous declaration of &#x27;freeGame&#x27; with type &#x27;void(void)&#x27;
  212 | void freeGame ();
      |      ^~~~~~~~
game.c: In function &#x27;playGame&#x27;:
game.c:120:16: error: too many arguments to function &#x27;updateInput&#x27;; expected 0, have 1
  120 |       if ((r = updateInput (&amp;game)))
      |                ^~~~~~~~~~~  ~~~~~
game.h:210:5: note: declared here
  210 | int updateInput ();
      |     ^~~~~~~~~~~
make[2]: *** [Makefile:411: game.o] Error 1
make[2]: Leaving directory &#x27;/build/gnujump-1.0.8/src&#x27;
make[1]: *** [Makefile:357: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/gnujump-1.0.8&#x27;
make: *** [Makefile:288: all] Error 2</pre>

libagar
<pre>      |                   ^~~~~~~~~~~~~~~~~~~~~~~
m_sparse_factor.c:1525:24: error: too many arguments to function &#x27;FindBiggestInColExclude&#x27;; expected 0, have 3
 1525 |     {   LargestInCol = FindBiggestInColExclude( Matrix, ChosenPivot, Step );
      |                        ^~~~~~~~~~~~~~~~~~~~~~~  ~~~~~~
m_sparse_factor.c:1437:13: note: declared here
 1437 | RealNumber  FindBiggestInColExclude();
      |             ^~~~~~~~~~~~~~~~~~~~~~~
m_sparse_factor.c: In function &#x27;SearchDiagonal&#x27;:
m_sparse_factor.c:1627:24: error: too many arguments to function &#x27;FindBiggestInColExclude&#x27;; expected 0, have 3
 1627 |         LargestInCol = FindBiggestInColExclude( Matrix, pDiag, Step );
      |                        ^~~~~~~~~~~~~~~~~~~~~~~  ~~~~~~
m_sparse_factor.c:1604:13: note: declared here
 1604 | RealNumber  FindBiggestInColExclude();
      |             ^~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [../mk/build.lib.mk:110: m_sparse_factor.lo] Error 1
make[2]: Leaving directory &#x27;/build/agar-1.5.0/math&#x27;
make: failure
make[1]: *** [../mk/build.lib.mk:201: _lib_shobjs] Error 1
make[1]: Leaving directory &#x27;/build/agar-1.5.0/math&#x27;
make: *** [mk/build.subdir.mk:32: all-subdir] Error 1</pre>

meritous
<pre>In file included from src/levelblit.c:35:
src/save.h:42:5: note: declared here
   42 | int IsSaveFile();
      |     ^~~~~~~~~~
src/levelblit.c: In function &#x27;ActivateTile&#x27;:
src/levelblit.c:2333:25: error: too many arguments to function &#x27;DoSaveGame&#x27;; expected 0, have 1
 2333 |                         DoSaveGame(save_filename);
      |                         ^~~~~~~~~~ ~~~~~~~~~~~~~
src/save.h:27:6: note: declared here
   27 | void DoSaveGame();
      |      ^~~~~~~~~~
src/levelblit.c: In function &#x27;SpecialTile&#x27;:
src/levelblit.c:2578:37: error: too many arguments to function &#x27;CanGetArtifact&#x27;; expected 0, have 1
 2578 |                                 if (CanGetArtifact(rooms[player_room].room_param)) {
      |                                     ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/levelblit.c:38:
src/boss.h:35:5: note: declared here
   35 | int CanGetArtifact();
      |     ^~~~~~~~~~~~~~
make: *** [&lt;builtin&gt;: src/levelblit.o] Error 1</pre>

nexuiz
<pre>make[1]: Entering directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;

========== darkplaces-glx (release) ==========
make darkplaces-glx \
	DP_MAKE_TARGET=linux DP_SOUND_API=ALSA \
	CFLAGS=&quot;-MMD  -DDP_FS_BASEDIR=&#x27;\&quot;/nix/store/5q42jd1fhb5xxr8l80ykmlnwb95v8nil-nexuiz-2.5.2/share/nexuiz\&quot;&#x27; -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement   -O2 -fno-strict-aliasing &quot;\
	LDFLAGS=&quot;-O2 -fno-strict-aliasing  -DSVNREVISION=`test -d .svn &amp;&amp; svnversion || echo -` -DBUILDTYPE=release -lm -lrt -ldl -L/usr/X11R6/lib64 -lX11 -lXpm -lXext -lXxf86dga -lXxf86vm -lasound &quot; LEVEL=2
make[2]: Entering directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
gcc -MMD  -DDP_FS_BASEDIR=&#x27;&quot;/nix/store/5q42jd1fhb5xxr8l80ykmlnwb95v8nil-nexuiz-2.5.2/share/nexuiz&quot;&#x27; -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement   -O2 -fno-strict-aliasing  -c sys_linux.c -o sys_linux.o
In file included from quakedef.h:49,
                 from sys_linux.c:1:
qtypes.h:9:26: error: cannot use keyword &#x27;false&#x27; as enumeration constant
    9 | typedef enum qboolean_e {false, true} qboolean;
      |                          ^~~~~
qtypes.h:9:26: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make[2]: *** [makefile.inc:501: sys_linux.o] Error 1
make[2]: Leaving directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
make[1]: *** [makefile.inc:446: bin-release] Error 2
make[1]: Leaving directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
make: *** [makefile.inc:360: cl-release] Error 2</pre>

perlPackages.SDL
<pre>      |                            ^~~~
lib/SDL_perl.c:659:1: note: in expansion of macro &#x27;XS_EXTERNAL&#x27;
  659 | XS_EXTERNAL(boot_SDL); /* prototype to pass -Wmissing-prototypes */
      | ^~~~~~~~~~~
lib/SDL_perl.xs:147:6: note: previous declaration of &#x27;boot_SDL&#x27; with type &#x27;void(void)&#x27;
  147 | void boot_SDL();
      |      ^~~~~~~~
lib/SDL_perl.c:660:13: error: conflicting types for &#x27;boot_SDL&#x27;; have &#x27;void(PerlInterpreter *, CV *)&#x27; {aka &#x27;void(struct interpreter *, struct cv *)&#x27;}
  660 | XS_EXTERNAL(boot_SDL)
      |             ^~~~~~~~
/nix/store/0m9dv7ml6vddmxj79s98l102d03sf9f1-perl-5.42.0/lib/perl5/5.42.0/x86_64-linux-thread-multi/CORE/XSUB.h:134:28: note: in definition of macro &#x27;XSPROTO&#x27;
  134 | #define XSPROTO(name) void name(pTHX_ CV* cv __attribute__unused__)
      |                            ^~~~
lib/SDL_perl.c:660:1: note: in expansion of macro &#x27;XS_EXTERNAL&#x27;
  660 | XS_EXTERNAL(boot_SDL)
      | ^~~~~~~~~~~
lib/SDL_perl.xs:147:6: note: previous declaration of &#x27;boot_SDL&#x27; with type &#x27;void(void)&#x27;
  147 | void boot_SDL();
      |      ^~~~~~~~
error building lib/SDL_perl.o from &#x27;lib/SDL_perl.c&#x27; at /nix/store/0m9dv7ml6vddmxj79s98l102d03sf9f1-perl-5.42.0/lib/perl5/5.42.0/ExtUtils/CBuilder/Base.pm line 193.</pre>

rott
<pre>  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
In file included from cin_glob.h:20,
                 from cin_evnt.c:21:
rt_def.h:330:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_actr.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from cin_glob.h:20,
                 from cin_glob.c:20:
rt_def.h:330:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_efct.o] Error 1
make: *** [&lt;builtin&gt;: cin_glob.o] Error 1
make: *** [&lt;builtin&gt;: cin_evnt.o] Error 1</pre>

rott-shareware
<pre>  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_efct.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from cin_glob.h:20,
                 from cin_actr.c:21:
rt_def.h:330:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_actr.o] Error 1
make: *** [&lt;builtin&gt;: cin_evnt.o] Error 1
In file included from cin_glob.h:20,
                 from cin_glob.c:20:
rt_def.h:330:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_glob.o] Error 1</pre>

rrootage
<pre>background.h:22:6: note: declared here
   22 | void initBackground();
      |      ^~~~~~~~~~~~~~
rr.c: At top level:
rr.c:81:6: error: conflicting types for &#x27;initGame&#x27;; have &#x27;void(int)&#x27;
   81 | void initGame(int stg) {
      |      ^~~~~~~~
In file included from rr.c:18:
rr.h:30:6: note: previous declaration of &#x27;initGame&#x27; with type &#x27;void(void)&#x27;
   30 | void initGame();
      |      ^~~~~~~~
rr.c: In function &#x27;initGame&#x27;:
rr.c:94:3: error: too many arguments to function &#x27;initBackground&#x27;; expected 0, have 1
   94 |   initBackground(sn);
      |   ^~~~~~~~~~~~~~ ~~
background.h:22:6: note: declared here
   22 | void initBackground();
      |      ^~~~~~~~~~~~~~
make: *** [&lt;builtin&gt;: rr.o] Error 1
make: Leaving directory &#x27;/build/rRootage/src&#x27;</pre>

soundtracker
<pre>  640 |         &amp;spin, prefs_scopesfreq_changed, NULL, FALSE, NULL);
      |                ^~~~~~~~~~~~~~~~~~~~~~~~
      |                |
      |                void (*)(GtkSpinButton *) {aka void (*)(struct _GtkSpinButton *)}
gui-subs.h:121:18: note: in definition of macro &#x27;gui_labelled_spin_button_new&#x27;
  121 | &quot;value-changed&quot;, callback, callbackdata, in_mainwindow, handler_id)
      |                  ^~~~~~~~
gui-subs.h:114:12: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(GtkSpinButton *)&#x27; {aka &#x27;void (*)(struct _GtkSpinButton *)&#x27;}
  114 |     void (*callback)(),
      |     ~~~~~~~^~~~~~~~~~~
gui-settings.c:52:1: note: &#x27;prefs_scopesfreq_changed&#x27; declared here
   52 | prefs_scopesfreq_changed(GtkSpinButton *spin)
      | ^~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:599: gui-settings.o] Error 1
make[3]: Leaving directory &#x27;/build/source/app&#x27;
make[2]: *** [Makefile:615: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/app&#x27;
make[1]: *** [Makefile:665: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:423: all] Error 2</pre>

t4kcommon
<pre>   48 |   size_t bytes_converted;
      |          ^~~~~~~~~~~~~~~
/build/source/src/t4k_convert_utf.c: In function &#x27;T4K_ConvertToUTF8&#x27;:
/build/source/src/t4k_convert_utf.c:99:10: warning: variable &#x27;bytes_converted&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
   99 |   size_t bytes_converted;
      |          ^~~~~~~~~~~~~~~
make[2]: *** [src/CMakeFiles/t4k_common.dir/build.make:261: src/CMakeFiles/t4k_common.dir/t4k_convert_utf.c.o] Error 1
In file included from /build/source/src/t4k_globals.h:37,
                 from /build/source/src/t4k_linewrap.c:25:
/build/source/src/t4k_common.h:129:4: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  129 |    false,
      |    ^~~~~
/build/source/src/t4k_common.h:129:4: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
/build/source/src/t4k_common.h:132:1: error: expected &#x27;;&#x27;, identifier or &#x27;(&#x27; before &#x27;bool&#x27;
  132 | bool;
      | ^~~~
/build/source/src/t4k_common.h:132:1: warning: useless type name in empty declaration
make[2]: *** [src/CMakeFiles/t4k_common.dir/build.make:275: src/CMakeFiles/t4k_common.dir/t4k_linewrap.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:151: src/CMakeFiles/t4k_common.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

uhexen2
<pre>In file included from ./quakeinc.h:29,
                 from ./quakedef.h:224,
                 from ../h2shared/gl_rlight.c:25:
../../common/q_stdinc.h:128:9: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  128 |         false = 0,
      |         ^~~~~
../../common/q_stdinc.h:128:9: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
In file included from quakeinc.h:29,
                 from quakedef.h:224,
                 from gl_rmisc.c:24:
../../common/q_stdinc.h:128:9: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  128 |         false = 0,
      |         ^~~~~
../../common/q_stdinc.h:128:9: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [Makefile:1194: gl_rlight.o] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:1194: gl_refrag.o] Error 1
make: *** [Makefile:1192: gl_rmisc.o] Error 1
make: *** [Makefile:1192: gl_rmain.o] Error 1
make: Leaving directory &#x27;/build/uhexen2-4ef664b/engine/hexen2&#x27;</pre>

vp
<pre>gcc -DHAVE_CONFIG_H -I. -I..     -g -O2 -I/SDL -I/nix/store/74n5wca5xcxxqn6c0ygbyzq620ki817z-SDL_compat-1.2.74/include/SDL -I/nix/store/74n5wca5xcxxqn6c0ygbyzq620ki817z-SDL_compat-1.2.74/include/SDL -I/nix/store/cij8c59rpd99wasybp9kqazx81v3i6bx-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT  -c -o input.o input.c
input.c: In function &#x27;handle_input&#x27;:
input.c:82:13: error: too many arguments to function &#x27;image_next&#x27;; expected 0, have 1
   82 |             image_next (0);
      |             ^~~~~~~~~~  ~
In file included from input.c:23:
image.h:27:5: note: declared here
   27 | int image_next ();
      |     ^~~~~~~~~~
input.c:86:13: error: too many arguments to function &#x27;image_prev&#x27;; expected 0, have 1
   86 |             image_prev (0);
      |             ^~~~~~~~~~  ~
image.h:28:5: note: declared here
   28 | int image_prev ();
      |     ^~~~~~~~~~
make[2]: *** [Makefile:412: input.o] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:407: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:346: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 24 packages failed to build:

- barrage
- caprice32
- freedroid
- frozen-bubble
- frozen-bubble.devdoc
- gmu
- gnu-smalltalk
- gnujump
- libagar
- libagar.devdoc
- meritous
- nexuiz
- perlPackages.SDL (perl5Packages.SDL)
- perlPackages.SDL.devdoc (perl5Packages.SDL.devdoc)
- rott
- rott-shareware
- rrootage
- soundtracker
- t4kcommon
- tuxtype
- uhexen2
- urbanterror
- vp
- vp.man

  :white_check_mark: 153 packages built:

- SDL (SDL_compat)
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
- armagetronad
- asap
- asap.dev
- asc
- atari800
- ataripp
- azimuth
- ballerburg
- blackvoxel
- bloodspilot-client
- bottles
- cgterm
- chickenPackages_5.chickenEggs.sdl-base
- curseofwar-sdl
- cuyo
- desmume
- dgen-sdl
- directfb
- dosbox
- egoboo
- fim
- fish-fillets-ng
- freedroidrpg
- freewheeling
- fuse-emulator
- gav
- gl117
- globulation2
- gltron
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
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
- keen4
- kobodeluxe
- lbreakout2
- libnsfb
- liquidwar
- lmms
- matrix-brandy
- meterbridge
- mjpegtoolsFull
- mjpegtoolsFull.lib
- netsurf-browser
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
- perlPackages.AlienSDL (perl5Packages.AlienSDL)
- perlPackages.AlienSDL.devdoc (perl5Packages.AlienSDL.devdoc)
- plib
- pokerth
- pokerth-server
- powermanga
- pterm
- qodem
- qradiolink
- quakespasm
- scorched3d
- sfxr
- sfxr-qt
- simgear
- simutrans_binaries
- smpeg
- smpeg.dev
- soi
- sparrow3d
- sparrow3d.dev
- speed-dreams
- stardust
- synaesthesia
- tecnoballz
- teetertorture
- tiny8086
- tinyemu
- titanion
- torus-trooper
- trunk-recorder
- tumiki-fighters
- ultimatestunts
- unscii
- unscii.extra
- vice
- xpilot-ng
- xwax
- zandronum-server
- zatackax
- zaz
- zod

---

Error logs: `aarch64-linux`

barrage
<pre>main.c:541:25: error: too many arguments to function &#x27;refresh_screen&#x27;; expected 0, have 1
  541 |                         refresh_screen(screen);
      |                         ^~~~~~~~~~~~~~ ~~~~~~
main.c:251:6: note: declared here
  251 | void refresh_screen()
      |      ^~~~~~~~~~~~~~
main.c: In function &#x27;main_loop&#x27;:
main.c:638:17: error: too many arguments to function &#x27;refresh_screen&#x27;; expected 0, have 1
  638 |                 refresh_screen(screen);
      |                 ^~~~~~~~~~~~~~ ~~~~~~
main.c:251:6: note: declared here
  251 | void refresh_screen()
      |      ^~~~~~~~~~~~~~
make[3]: *** [Makefile:434: main.o] Error 1
make[3]: Leaving directory &#x27;/build/barrage-1.0.7/src&#x27;
make[2]: *** [Makefile:450: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/barrage-1.0.7/src&#x27;
make[1]: *** [Makefile:460: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/barrage-1.0.7&#x27;
make: *** [Makefile:357: all] Error 2</pre>

caprice32
<pre>src/cartridge.cpp:131:32: error: &#x27;chunkSize&#x27; was not declared in this scope; did you mean &#x27;chunkId&#x27;?
  131 |          } else if(chunkKept &lt; chunkSize) {
      |                                ^~~~~~~~~
      |                                chunkId
src/cartridge.cpp:138:10: error: &#x27;cartridgeOffset&#x27; was not declared in this scope; did you mean &#x27;cartridge_init&#x27;?
  138 |          cartridgeOffset += CARTRIDGE_PAGE_SIZE;
      |          ^~~~~~~~~~~~~~~
      |          cartridge_init
src/cartridge.cpp:138:29: error: &#x27;CARTRIDGE_PAGE_SIZE&#x27; was not declared in this scope
  138 |          cartridgeOffset += CARTRIDGE_PAGE_SIZE;
      |                             ^~~~~~~~~~~~~~~~~~~
src/cartridge.cpp:139:20: error: &#x27;chunkSize&#x27; was not declared in this scope; did you mean &#x27;chunkId&#x27;?
  139 |          offset += chunkSize;
      |                    ^~~~~~~~~
      |                    chunkId
src/cartridge.cpp:144:29: error: &#x27;cartridgeOffset&#x27; was not declared in this scope; did you mean &#x27;cartridge_init&#x27;?
  144 |    memset(&amp;pbCartridgeImage[cartridgeOffset], 0, CARTRIDGE_MAX_SIZE-cartridgeOffset);
      |                             ^~~~~~~~~~~~~~~
      |                             cartridge_init
make: *** [makefile:143: obj/linux/src/cartridge.o] Error 1</pre>

freedroid
<pre>build flags: SHELL=/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash
make  all-recursive
make[1]: Entering directory &#x27;/build/source&#x27;
Making all in src
make[2]: Entering directory &#x27;/build/source/src&#x27;
gcc -DHAVE_CONFIG_H -I. -I..  -DLOCAL_DATADIR=\&quot;..\&quot;   -g -O2  -I/SDL -I/nix/store/5zn34lbr6lm48m318blbdw4fgi9x10lp-SDL_compat-1.2.74/include/SDL -I/nix/store/w39jk8b2qfabl3vbp3i3gdfrr1ydvns7-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -I/nix/store/8wm2mcwx40n1g9pvhy2nxsh0qahhvl9g-SDL_gfx-2.0.27/include/SDL -I/nix/store/nl7fvj98g6ddjd6m3k8xqbj6pw23dyr4-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/5zn34lbr6lm48m318blbdw4fgi9x10lp-SDL_compat-1.2.74/include/SDL -I/nix/store/w39jk8b2qfabl3vbp3i3gdfrr1ydvns7-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -I/nix/store/8wm2mcwx40n1g9pvhy2nxsh0qahhvl9g-SDL_gfx-2.0.27/include/SDL -I/nix/store/nl7fvj98g6ddjd6m3k8xqbj6pw23dyr4-SDL_mixer-1.2.12-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT  -DFD_DATADIR=&#x27;&quot;/nix/store/0xp9b83xzzw073ks3h794w99v85dwjgg-freedroid-1.2.1/share/freedroid&quot;&#x27; -c -o freedroid-BFont.o `test -f &#x27;BFont.c&#x27; || echo &#x27;./&#x27;`BFont.c
In file included from proto.h:28,
                 from BFont.c:9:
struct.h:40:14: error: &#x27;bool&#x27; cannot be defined via &#x27;typedef&#x27;
   40 | typedef char bool;
      |              ^~~~
struct.h:40:14: note: &#x27;bool&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
struct.h:40:1: warning: useless type name in empty declaration
   40 | typedef char bool;
      | ^~~~~~~
make[2]: *** [Makefile:561: freedroid-BFont.o] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:462: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:360: all] Error 2</pre>

gmu
<pre>  100 |   return __builtin___strncpy_chk (__dest, __src, __len,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  101 |                                   __glibc_objsize (__dest));
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~
src/util.c: In function &#x27;get_file_matching_given_pattern_alloc&#x27;:
src/util.c:225:33: warning: &#x27;__builtin___strncpy_chk&#x27; output may be truncated copying between 0 and 255 bytes from a string of length 255 [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation8;;]
  225 |                                 strncpy(res_str+k, str_to_insert, copy_len);
      |                                 ^
Compiling log.o
All frontends have been built.
Compiling src/core.c
src/core.c:661:33: error: &#x27;bool&#x27; cannot be used here
  661 | static void set_gmu_running(int bool)
      |                                 ^~~~
src/core.c:661:33: note: &#x27;bool&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
src/core.c: In function &#x27;set_gmu_running&#x27;:
src/core.c:664:23: error: expected expression before &#x27;bool&#x27;
  664 |         gmu_running = bool;
      |                       ^~~~
make: *** [Makefile:125: core.o] Error 1</pre>

gnu-smalltalk
<pre>      |            ^~~~~~~~~~~~~~~~
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -g -O2 -Wall -Wdeclaration-after-statement -Wno-format -Wpointer-arith -Wno-pointer-sign -Wno-switch -Wwrite-strings -Wno-strict-aliasing -fno-gcse -fstrict-aliasing -c lrint.c  -fPIC -DPIC -o .libs/lrint.o
regex.c: In function &#x27;memcmp_translate&#x27;:
regex.c:4082:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
 4082 | memcmp_translate (s1, s2, len)
      | ^~~~~~~~~~~~~~~~
regex.c: In function &#x27;pre_copy_registers&#x27;:
regex.c:4098:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
 4098 | pre_copy_registers (regs1, regs2)
      | ^~~~~~~~~~~~~~~~~~
regex.c: In function &#x27;pre_free_registers&#x27;:
regex.c:4126:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
 4126 | pre_free_registers (regs)
      | ^~~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:490: regex.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/smalltalk-3.2.5/lib-src&#x27;
make[1]: *** [Makefile:963: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/smalltalk-3.2.5&#x27;
make: *** [Makefile:579: all] Error 2</pre>

gnujump
<pre>gcc -DLOCALEDIR=\&quot;/nix/store/wd8vdznf8w1qxypdqnhx0pwfzir18jp5-gnujump-1.0.8/share/locale\&quot; -DHAVE_CONFIG_H -I. -I..     -g -O2 -I/SDL -I/nix/store/5zn34lbr6lm48m318blbdw4fgi9x10lp-SDL_compat-1.2.74/include/SDL -I/nix/store/w39jk8b2qfabl3vbp3i3gdfrr1ydvns7-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -I/nix/store/nl7fvj98g6ddjd6m3k8xqbj6pw23dyr4-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/5zn34lbr6lm48m318blbdw4fgi9x10lp-SDL_compat-1.2.74/include/SDL -I/nix/store/w39jk8b2qfabl3vbp3i3gdfrr1ydvns7-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -I/nix/store/nl7fvj98g6ddjd6m3k8xqbj6pw23dyr4-SDL_mixer-1.2.12-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -Wall   -g -DPREFIX=\&quot;/nix/store/wd8vdznf8w1qxypdqnhx0pwfzir18jp5-gnujump-1.0.8\&quot; -DDATA_PREFIX=\&quot;/nix/store/wd8vdznf8w1qxypdqnhx0pwfzir18jp5-gnujump-1.0.8/share\&quot; -c game.c
game.c:33:1: error: conflicting types for &#x27;freeGame&#x27;; have &#x27;void(game_t *)&#x27; {aka &#x27;void(struct game *)&#x27;}
   33 | freeGame (game_t * game)
      | ^~~~~~~~
In file included from game.c:22:
game.h:212:6: note: previous declaration of &#x27;freeGame&#x27; with type &#x27;void(void)&#x27;
  212 | void freeGame ();
      |      ^~~~~~~~
game.c: In function &#x27;playGame&#x27;:
game.c:120:16: error: too many arguments to function &#x27;updateInput&#x27;; expected 0, have 1
  120 |       if ((r = updateInput (&amp;game)))
      |                ^~~~~~~~~~~  ~~~~~
game.h:210:5: note: declared here
  210 | int updateInput ();
      |     ^~~~~~~~~~~
make[2]: *** [Makefile:411: game.o] Error 1
make[2]: Leaving directory &#x27;/build/gnujump-1.0.8/src&#x27;
make[1]: *** [Makefile:357: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/gnujump-1.0.8&#x27;
make: *** [Makefile:288: all] Error 2</pre>

libagar
<pre>      |                   ^~~~~~~~~~~~~~~~~~~~~~~
m_sparse_factor.c:1525:24: error: too many arguments to function &#x27;FindBiggestInColExclude&#x27;; expected 0, have 3
 1525 |     {   LargestInCol = FindBiggestInColExclude( Matrix, ChosenPivot, Step );
      |                        ^~~~~~~~~~~~~~~~~~~~~~~  ~~~~~~
m_sparse_factor.c:1437:13: note: declared here
 1437 | RealNumber  FindBiggestInColExclude();
      |             ^~~~~~~~~~~~~~~~~~~~~~~
m_sparse_factor.c: In function &#x27;SearchDiagonal&#x27;:
m_sparse_factor.c:1627:24: error: too many arguments to function &#x27;FindBiggestInColExclude&#x27;; expected 0, have 3
 1627 |         LargestInCol = FindBiggestInColExclude( Matrix, pDiag, Step );
      |                        ^~~~~~~~~~~~~~~~~~~~~~~  ~~~~~~
m_sparse_factor.c:1604:13: note: declared here
 1604 | RealNumber  FindBiggestInColExclude();
      |             ^~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [../mk/build.lib.mk:110: m_sparse_factor.lo] Error 1
make[2]: Leaving directory &#x27;/build/agar-1.5.0/math&#x27;
make: failure
make[1]: *** [../mk/build.lib.mk:201: _lib_shobjs] Error 1
make[1]: Leaving directory &#x27;/build/agar-1.5.0/math&#x27;
make: *** [mk/build.subdir.mk:32: all-subdir] Error 1</pre>

meritous
<pre>In file included from src/levelblit.c:35:
src/save.h:42:5: note: declared here
   42 | int IsSaveFile();
      |     ^~~~~~~~~~
src/levelblit.c: In function &#x27;ActivateTile&#x27;:
src/levelblit.c:2333:25: error: too many arguments to function &#x27;DoSaveGame&#x27;; expected 0, have 1
 2333 |                         DoSaveGame(save_filename);
      |                         ^~~~~~~~~~ ~~~~~~~~~~~~~
src/save.h:27:6: note: declared here
   27 | void DoSaveGame();
      |      ^~~~~~~~~~
src/levelblit.c: In function &#x27;SpecialTile&#x27;:
src/levelblit.c:2578:37: error: too many arguments to function &#x27;CanGetArtifact&#x27;; expected 0, have 1
 2578 |                                 if (CanGetArtifact(rooms[player_room].room_param)) {
      |                                     ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/levelblit.c:38:
src/boss.h:35:5: note: declared here
   35 | int CanGetArtifact();
      |     ^~~~~~~~~~~~~~
make: *** [&lt;builtin&gt;: src/levelblit.o] Error 1</pre>

nexuiz
<pre>make[1]: Entering directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;

========== darkplaces-glx (release) ==========
make darkplaces-glx \
	DP_MAKE_TARGET=linux DP_SOUND_API=ALSA \
	CFLAGS=&quot;-MMD  -DDP_FS_BASEDIR=&#x27;\&quot;/nix/store/ksjw6mak77smi6ppaiixmp6xk9pa10n3-nexuiz-2.5.2/share/nexuiz\&quot;&#x27; -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement   -O2 -fno-strict-aliasing &quot;\
	LDFLAGS=&quot;-O2 -fno-strict-aliasing  -DSVNREVISION=`test -d .svn &amp;&amp; svnversion || echo -` -DBUILDTYPE=release -lm -lrt -ldl -L/usr/X11R6/lib -lX11 -lXpm -lXext -lXxf86dga -lXxf86vm -lasound &quot; LEVEL=2
make[2]: Entering directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
gcc -MMD  -DDP_FS_BASEDIR=&#x27;&quot;/nix/store/ksjw6mak77smi6ppaiixmp6xk9pa10n3-nexuiz-2.5.2/share/nexuiz&quot;&#x27; -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement   -O2 -fno-strict-aliasing  -c sys_linux.c -o sys_linux.o
In file included from quakedef.h:49,
                 from sys_linux.c:1:
qtypes.h:9:26: error: cannot use keyword &#x27;false&#x27; as enumeration constant
    9 | typedef enum qboolean_e {false, true} qboolean;
      |                          ^~~~~
qtypes.h:9:26: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make[2]: *** [makefile.inc:501: sys_linux.o] Error 1
make[2]: Leaving directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
make[1]: *** [makefile.inc:446: bin-release] Error 2
make[1]: Leaving directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
make: *** [makefile.inc:360: cl-release] Error 2</pre>

perlPackages.SDL
<pre>      |                            ^~~~
lib/SDL_perl.c:659:1: note: in expansion of macro &#x27;XS_EXTERNAL&#x27;
  659 | XS_EXTERNAL(boot_SDL); /* prototype to pass -Wmissing-prototypes */
      | ^~~~~~~~~~~
lib/SDL_perl.xs:147:6: note: previous declaration of &#x27;boot_SDL&#x27; with type &#x27;void(void)&#x27;
  147 | void boot_SDL();
      |      ^~~~~~~~
lib/SDL_perl.c:660:13: error: conflicting types for &#x27;boot_SDL&#x27;; have &#x27;void(PerlInterpreter *, CV *)&#x27; {aka &#x27;void(struct interpreter *, struct cv *)&#x27;}
  660 | XS_EXTERNAL(boot_SDL)
      |             ^~~~~~~~
/nix/store/w6yhlyl43f4630d5nmklc621wjldx6vw-perl-5.42.0/lib/perl5/5.42.0/aarch64-linux-thread-multi/CORE/XSUB.h:134:28: note: in definition of macro &#x27;XSPROTO&#x27;
  134 | #define XSPROTO(name) void name(pTHX_ CV* cv __attribute__unused__)
      |                            ^~~~
lib/SDL_perl.c:660:1: note: in expansion of macro &#x27;XS_EXTERNAL&#x27;
  660 | XS_EXTERNAL(boot_SDL)
      | ^~~~~~~~~~~
lib/SDL_perl.xs:147:6: note: previous declaration of &#x27;boot_SDL&#x27; with type &#x27;void(void)&#x27;
  147 | void boot_SDL();
      |      ^~~~~~~~
error building lib/SDL_perl.o from &#x27;lib/SDL_perl.c&#x27; at /nix/store/w6yhlyl43f4630d5nmklc621wjldx6vw-perl-5.42.0/lib/perl5/5.42.0/ExtUtils/CBuilder/Base.pm line 193.</pre>

rott
<pre>  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
In file included from cin_glob.h:20,
                 from cin_glob.c:20:
rt_def.h:330:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  330 |   false, true
      |   ^~~~~
make: *** [&lt;builtin&gt;: cin_actr.o] Error 1
make: *** Waiting for unfinished jobs....
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_evnt.o] Error 1
In file included from cin_glob.h:20,
                 from cin_efct.c:21:
rt_def.h:330:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_glob.o] Error 1
make: *** [&lt;builtin&gt;: cin_efct.o] Error 1</pre>

rott-shareware
<pre>  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
In file included from cin_glob.h:20,
                 from cin_glob.c:20:
rt_def.h:330:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_actr.o] Error 1
make: *** Waiting for unfinished jobs....
make: *** [&lt;builtin&gt;: cin_efct.o] Error 1
make: *** [&lt;builtin&gt;: cin_glob.o] Error 1
In file included from cin_glob.h:20,
                 from cin_evnt.c:21:
rt_def.h:330:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  330 |   false, true
      |   ^~~~~
rt_def.h:330:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [&lt;builtin&gt;: cin_evnt.o] Error 1</pre>

rrootage
<pre>background.h:22:6: note: declared here
   22 | void initBackground();
      |      ^~~~~~~~~~~~~~
rr.c: At top level:
rr.c:81:6: error: conflicting types for &#x27;initGame&#x27;; have &#x27;void(int)&#x27;
   81 | void initGame(int stg) {
      |      ^~~~~~~~
In file included from rr.c:18:
rr.h:30:6: note: previous declaration of &#x27;initGame&#x27; with type &#x27;void(void)&#x27;
   30 | void initGame();
      |      ^~~~~~~~
rr.c: In function &#x27;initGame&#x27;:
rr.c:94:3: error: too many arguments to function &#x27;initBackground&#x27;; expected 0, have 1
   94 |   initBackground(sn);
      |   ^~~~~~~~~~~~~~ ~~
background.h:22:6: note: declared here
   22 | void initBackground();
      |      ^~~~~~~~~~~~~~
make: *** [&lt;builtin&gt;: rr.o] Error 1
make: Leaving directory &#x27;/build/rRootage/src&#x27;</pre>

soundtracker
<pre>  640 |         &amp;spin, prefs_scopesfreq_changed, NULL, FALSE, NULL);
      |                ^~~~~~~~~~~~~~~~~~~~~~~~
      |                |
      |                void (*)(GtkSpinButton *) {aka void (*)(struct _GtkSpinButton *)}
gui-subs.h:121:18: note: in definition of macro &#x27;gui_labelled_spin_button_new&#x27;
  121 | &quot;value-changed&quot;, callback, callbackdata, in_mainwindow, handler_id)
      |                  ^~~~~~~~
gui-subs.h:114:12: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(GtkSpinButton *)&#x27; {aka &#x27;void (*)(struct _GtkSpinButton *)&#x27;}
  114 |     void (*callback)(),
      |     ~~~~~~~^~~~~~~~~~~
gui-settings.c:52:1: note: &#x27;prefs_scopesfreq_changed&#x27; declared here
   52 | prefs_scopesfreq_changed(GtkSpinButton *spin)
      | ^~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:599: gui-settings.o] Error 1
make[3]: Leaving directory &#x27;/build/source/app&#x27;
make[2]: *** [Makefile:615: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/app&#x27;
make[1]: *** [Makefile:665: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:423: all] Error 2</pre>

t4kcommon
<pre>      |      ^~~~~~~~~
/build/source/src/t4k_loaders.c:324:3: warning: &#x27;rsvg_handle_get_dimensions&#x27; is deprecated: Use &#x27;rsvg_handle_get_intrinsic_size_in_pixels&#x27; instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  324 |   rsvg_handle_get_dimensions(file_handle, &amp;dimensions);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/wjixbprh2dj2g1inzkjm4hf68c7b0jw2-librsvg-2.61.3-dev/include/librsvg-2.0/librsvg/rsvg.h:666:6: note: declared here
  666 | void rsvg_handle_get_dimensions (RsvgHandle *handle, RsvgDimensionData *dimension_data);
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/t4k_loaders.c:332:3: warning: &#x27;rsvg_term&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  332 |   rsvg_term();
      |   ^~~~~~~~~
/nix/store/wjixbprh2dj2g1inzkjm4hf68c7b0jw2-librsvg-2.61.3-dev/include/librsvg-2.0/librsvg/rsvg.h:1223:6: note: declared here
 1223 | void rsvg_term (void);
      |      ^~~~~~~~~
/build/source/src/t4k_loaders.c: In function &#x27;saveSVGInfo&#x27;:
/build/source/src/t4k_loaders.c:841:7: warning: variable &#x27;ret&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  841 |   int ret = 0;
      |       ^~~
make[2]: *** [src/CMakeFiles/t4k_common.dir/build.make:289: src/CMakeFiles/t4k_common.dir/t4k_loaders.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:151: src/CMakeFiles/t4k_common.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

uhexen2
<pre>In file included from ./quakeinc.h:29,
                 from ./quakedef.h:224,
                 from ../h2shared/gl_rlight.c:25:
../../common/q_stdinc.h:128:9: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  128 |         false = 0,
      |         ^~~~~
../../common/q_stdinc.h:128:9: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
In file included from quakeinc.h:29,
                 from quakedef.h:224,
                 from gl_rmisc.c:24:
../../common/q_stdinc.h:128:9: error: cannot use keyword &#x27;false&#x27; as enumeration constant
  128 |         false = 0,
      |         ^~~~~
../../common/q_stdinc.h:128:9: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [Makefile:1194: gl_refrag.o] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:1192: gl_rmain.o] Error 1
make: *** [Makefile:1194: gl_rlight.o] Error 1
make: *** [Makefile:1192: gl_rmisc.o] Error 1
make: Leaving directory &#x27;/build/uhexen2-4ef664b/engine/hexen2&#x27;</pre>

urbanterror
<pre>    -funroll-loops
    -fomit-frame-pointer

  Output:
    build/release-linux-aarch64/Quake3-UrT-Ded.aarch64
    build/release-linux-aarch64/Quake3-UrT.aarch64

make[2]: Entering directory &#x27;/build/urbanterror-source&#x27;
DED_CC code/server/sv_bot.c
In file included from code/server/../qcommon/q_shared.h:120,
                 from code/server/server.h:24,
                 from code/server/sv_bot.c:24:
code/server/../qcommon/q_platform.h:272:2: error: #error &quot;Architecture not supported&quot;
  272 | #error &quot;Architecture not supported&quot;
      |  ^~~~~
make[2]: *** [Makefile:1765: build/release-linux-aarch64/ded/sv_bot.o] Error 1
make[2]: Leaving directory &#x27;/build/urbanterror-source&#x27;
make[1]: *** [Makefile:1000: targets] Error 2
make[1]: Leaving directory &#x27;/build/urbanterror-source&#x27;
make: *** [Makefile:977: release] Error 2</pre>

vp
<pre>gcc -DHAVE_CONFIG_H -I. -I..     -g -O2 -I/SDL -I/nix/store/5zn34lbr6lm48m318blbdw4fgi9x10lp-SDL_compat-1.2.74/include/SDL -I/nix/store/5zn34lbr6lm48m318blbdw4fgi9x10lp-SDL_compat-1.2.74/include/SDL -I/nix/store/w39jk8b2qfabl3vbp3i3gdfrr1ydvns7-SDL_image-1.2.12-unstable-2025-11-06-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT  -c -o input.o input.c
input.c: In function &#x27;handle_input&#x27;:
input.c:82:13: error: too many arguments to function &#x27;image_next&#x27;; expected 0, have 1
   82 |             image_next (0);
      |             ^~~~~~~~~~  ~
In file included from input.c:23:
image.h:27:5: note: declared here
   27 | int image_next ();
      |     ^~~~~~~~~~
input.c:86:13: error: too many arguments to function &#x27;image_prev&#x27;; expected 0, have 1
   86 |             image_prev (0);
      |             ^~~~~~~~~~  ~
image.h:28:5: note: declared here
   28 | int image_prev ();
      |     ^~~~~~~~~~
make[2]: *** [Makefile:412: input.o] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:407: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:346: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 30 packages failed to build:

- ballerburg
- dosbox
- dwarf-fortress (dwarf-fortress-packages.dwarf-fortress, dwarf-fortress-packages.dwarf-fortress_0_47_05)
- dwarf-fortress-packages.dwarf-fortress-original
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- egoboo
- frozen-bubble
- frozen-bubble.devdoc
- gmu
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- grafx2
- grafx2.man
- keen4
- open-watcom-v2
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- open-watcom-v2-unwrapped
- perlPackages.SDL (perl5Packages.SDL)
- perlPackages.SDL.devdoc (perl5Packages.SDL.devdoc)
- trunk-recorder

  :white_check_mark: 53 packages built:

- SDL (SDL_compat)
- SDL_Pango
- SDL_gfx
- SDL_image
- SDL_image.dev
- SDL_mixer
- SDL_mixer.dev
- SDL_net
- SDL_sound
- SDL_ttf
- asap
- asap.dev
- cgterm
- cheesecutter
- chickenPackages_5.chickenEggs.sdl-base
- curseofwar-sdl
- dgen-sdl
- goattracker
- goattracker-stereo
- haskellPackages.SDL
- haskellPackages.SDL-gfx
- haskellPackages.SDL-gfx.data
- haskellPackages.SDL-gfx.doc
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- haskellPackages.SDL-ttf
- haskellPackages.SDL-ttf.data
- haskellPackages.SDL-ttf.doc
- haskellPackages.SDL.data
- haskellPackages.SDL.doc
- haskellPackages.elerea-sdl
- haskellPackages.elerea-sdl.doc
- hyperrogue
- katawa-shoujo
- libnsfb
- matrix-brandy
- mjpegtoolsFull
- mjpegtoolsFull.lib
- mp3blaster
- netsurf-browser
- onscripter
- perlPackages.AlienSDL (perl5Packages.AlienSDL)
- perlPackages.AlienSDL.devdoc (perl5Packages.AlienSDL.devdoc)
- qodem
- rott
- rott-shareware
- smpeg
- smpeg.dev
- teetertorture
- unscii
- unscii.extra
- zatackax

---

Error logs: `x86_64-darwin`

ballerburg
<pre>/nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h:881:1: note: &#x27;strcpy&#x27; has been explicitly marked deprecated here
  881 | __deprecated_msg(&quot;use strlcpy&quot;)
      | ^
/nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
/nix/build/nix-13996-2957970257/ballerburg/src/baller1.c:419:3: warning: expression result unused [-Wunused-value]
  419 |                 strcpy(s3, _(&quot;and upon hearing this, the people capitulated. )&quot;));
      |                 ^~~~~~
/nix/build/nix-13996-2957970257/ballerburg/src/baller1.c:428:3: warning: expression result unused [-Wunused-value]
  428 |                 strcpy(s3, _(&quot;  because of the hopeless situation. )&quot;));
      |                 ^~~~~~
/nix/build/nix-13996-2957970257/ballerburg/src/baller1.c:435:3: warning: expression result unused [-Wunused-value]
  435 |                 strcpy(s2, _(&quot;( The limit of maximum rounds has been reached.&quot;));
      |                 ^~~~~~
10 warnings and 5 errors generated.
make[2]: *** [src/CMakeFiles/ballerburg.dir/build.make:79: src/CMakeFiles/ballerburg.dir/baller1.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:218: src/CMakeFiles/ballerburg.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

dosbox
<pre>      DOSBOX_Init() in dosbox.o
  &quot;Property::Set_values(char const* const*)&quot;, referenced from:
      DOSBOX_Init() in dosbox.o
  &quot;Property::Set_help(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;)&quot;, referenced from:
      DOSBOX_Init() in dosbox.o
  &quot;Section_prop::Get_string(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) const&quot;, referenced from:
      DOSBOX_RealInit(Section*) in dosbox.o
  &quot;_cpudecoder&quot;, referenced from:
      Normal_Loop() in dosbox.o
  &quot;_int10&quot;, referenced from:
      DOSBOX_RealInit(Section*) in dosbox.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:411: dosbox] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-13996-2957970263/dosbox-0.74-3/src&#x27;
make[2]: *** [Makefile:448: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-13996-2957970263/dosbox-0.74-3/src&#x27;
make[1]: *** [Makefile:383: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-13996-2957970263/dosbox-0.74-3&#x27;
make: *** [Makefile:324: all] Error 2</pre>

dwarf-fortress-packages.dwarf-fortress-original
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Original MD5: 232024887e8312916a503c80b6c70f45
installPhase completed in 37 seconds
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-13996-2957970265/ in /nix/store/c6x52wndp0y0gd4f0kb2wa1yzzrbxk59-dwarf-fortress-0.47.05...
patching script interpreter paths in /nix/store/c6x52wndp0y0gd4f0kb2wa1yzzrbxk59-dwarf-fortress-0.47.05
/nix/store/c6x52wndp0y0gd4f0kb2wa1yzzrbxk59-dwarf-fortress-0.47.05/df: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
ERROR: noBrokenSymlinks: the symlink /nix/store/c6x52wndp0y0gd4f0kb2wa1yzzrbxk59-dwarf-fortress-0.47.05/libs/SDL_image.framework/Frameworks points to a missing target: /nix/store/c6x52wndp0y0gd4f0kb2wa1yzzrbxk59-dwarf-fortress-0.47.05/libs/SDL_image.framework/Versions/Current/Frameworks
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
Patched MD5: ac9dc89935d1e8bd8d72b2fcb286ccb4</pre>

egoboo
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8fsq6zykzgf89pdk4g0wvahnkhxjgc2q-egoboo-2.7.3.tar.gz
source root is egoboo-2.7.3
setting SOURCE_DATE_EPOCH to timestamp 1242826092 of file &quot;egoboo-2.7.3/setup.txt&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Entering directory &#x27;/nix/build/nix-13996-2957970283/egoboo-2.7.3/source/enet&#x27;
gcc -Os -Iinclude   -c -o host.o host.c
make: gcc: No such file or directory
make: *** [&lt;builtin&gt;: host.o] Error 127
make: Leaving directory &#x27;/nix/build/nix-13996-2957970283/egoboo-2.7.3/source/enet&#x27;</pre>

gmu
<pre>Target device: unknown
Enabled features:

Decoders:
mpg123 enabled
Vorbis enabled
FLAC enabled
Speex enabled

Frontends:
SDL_gfx support disabled
Web frontend enabled
Log frontend enabled
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash PREFIX=\$\(out\)
Building decoders/mpg123.so from src/decoders/mpg123.c
ld: unknown option: -export-dynamic
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:204: decoders/mpg123.so] Error 1</pre>

grafx2
<pre>/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash: line 1: which: command not found
/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash: line 1: which: command not found
/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash: line 1: which: command not found
/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash: line 1: which: command not found
Building dependencies for input.c
input.c:1650:26: error: function-like macro &#x27;SDL_VERSION_ATLEAST&#x27; is not defined
 1650 | #if defined(USE_SDL2) &amp;&amp; SDL_VERSION_ATLEAST(2, 0, 4)
      |                          ^
input.c:1661:26: error: function-like macro &#x27;SDL_VERSION_ATLEAST&#x27; is not defined
 1661 | #if defined(USE_SDL2) &amp;&amp; SDL_VERSION_ATLEAST(2, 0, 4)
      |                          ^
2 errors generated.
if [ -d ../3rdparty ] ; then make -C ../3rdparty 6502 ; fi
if [ -f ../3rdparty/6502/sources/6502.c ] ; then cp ../3rdparty/6502/sources/6502.c 6502.c ; fi
if [ -f ../3rdparty/6502/API/emulation/CPU/6502.h ] ; then cp ../3rdparty/6502/API/emulation/CPU/6502.h 6502.h ; fi
if [ -d ../3rdparty ] ; then make -C ../3rdparty recoil ; fi
if [ -f ../3rdparty/recoil-/recoil.c ] ; then cp ../3rdparty/recoil-/recoil.c recoil.c ; fi
if [ -f ../3rdparty/recoil-/recoil.h ] ; then cp ../3rdparty/recoil-/recoil.h recoil.h ; fi
make: *** No rule to make target &#x27;SDL.h&#x27;, needed by &#x27;../obj/macosx-sdl/main.o&#x27;.  Stop.
make: Leaving directory &#x27;/nix/build/nix-13996-2957970270/grafx2/src&#x27;</pre>

perlPackages.SDL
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
Files=58, Tests=3833, 283 wallclock secs ( 0.84 usr  0.38 sys + 131.87 cusr 20.06 csys = 153.15 CPU)
Result: FAIL
Failed 1/58 test programs. 1/3833 subtests failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- ballerburg
- dosbox
- egoboo
- frozen-bubble
- frozen-bubble.devdoc
- gmu
- grafx2
- grafx2.man
- keen4
- open-watcom-v2
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- open-watcom-v2-unwrapped
- perlPackages.SDL (perl5Packages.SDL)
- perlPackages.SDL.devdoc (perl5Packages.SDL.devdoc)
- trunk-recorder

  :white_check_mark: 61 packages built:

- SDL (SDL_compat)
- SDL_Pango
- SDL_gfx
- SDL_image
- SDL_image.dev
- SDL_mixer
- SDL_mixer.dev
- SDL_net
- SDL_sound
- SDL_ttf
- asap
- asap.dev
- cgterm
- chickenPackages_5.chickenEggs.sdl-base
- curseofwar-sdl
- dgen-sdl
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- goattracker
- goattracker-stereo
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- haskellPackages.SDL
- haskellPackages.SDL-gfx
- haskellPackages.SDL-gfx.data
- haskellPackages.SDL-gfx.doc
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- haskellPackages.SDL-ttf
- haskellPackages.SDL-ttf.data
- haskellPackages.SDL-ttf.doc
- haskellPackages.SDL.data
- haskellPackages.SDL.doc
- haskellPackages.elerea-sdl
- haskellPackages.elerea-sdl.doc
- hyperrogue
- libnsfb
- matrix-brandy
- mjpegtoolsFull
- mjpegtoolsFull.lib
- mp3blaster
- netsurf-browser
- onscripter
- perlPackages.AlienSDL (perl5Packages.AlienSDL)
- perlPackages.AlienSDL.devdoc (perl5Packages.AlienSDL.devdoc)
- qodem
- rott
- rott-shareware
- smpeg
- smpeg.dev
- teetertorture
- unscii
- unscii.extra
- zatackax

---

Error logs: `aarch64-darwin`

ballerburg
<pre>  435 |                 strcpy(s2, _(&quot;( The limit of maximum rounds has been reached.&quot;));
      |                 ^
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h:883:14: note: &#x27;strcpy&#x27; has been explicitly marked unavailable here
  883 | extern char *strcpy(char *, const char *);
      |              ^
/nix/build/nix-4050-1405384006/ballerburg/src/baller1.c:419:3: warning: expression result unused [-Wunused-value]
  419 |                 strcpy(s3, _(&quot;and upon hearing this, the people capitulated. )&quot;));
      |                 ^~~~~~
/nix/build/nix-4050-1405384006/ballerburg/src/baller1.c:428:3: warning: expression result unused [-Wunused-value]
  428 |                 strcpy(s3, _(&quot;  because of the hopeless situation. )&quot;));
      |                 ^~~~~~
/nix/build/nix-4050-1405384006/ballerburg/src/baller1.c:435:3: warning: expression result unused [-Wunused-value]
  435 |                 strcpy(s2, _(&quot;( The limit of maximum rounds has been reached.&quot;));
      |                 ^~~~~~
5 warnings and 10 errors generated.
make[2]: *** [src/CMakeFiles/ballerburg.dir/build.make:79: src/CMakeFiles/ballerburg.dir/baller1.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 33%] Building C object src/CMakeFiles/ballerburg.dir/cannoneer.c.o
make[1]: *** [CMakeFiles/Makefile2:218: src/CMakeFiles/ballerburg.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

dosbox
<pre>      DOSBOX_Init() in dosbox.o
  &quot;Property::Set_values(char const* const*)&quot;, referenced from:
      DOSBOX_Init() in dosbox.o
  &quot;Property::Set_help(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;)&quot;, referenced from:
      DOSBOX_Init() in dosbox.o
  &quot;Section_prop::Get_string(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;) const&quot;, referenced from:
      DOSBOX_RealInit(Section*) in dosbox.o
  &quot;_cpudecoder&quot;, referenced from:
      Normal_Loop() in dosbox.o
  &quot;_int10&quot;, referenced from:
      DOSBOX_RealInit(Section*) in dosbox.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:411: dosbox] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-4050-1405384012/dosbox-0.74-3/src&#x27;
make[2]: *** [Makefile:448: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-4050-1405384012/dosbox-0.74-3/src&#x27;
make[1]: *** [Makefile:383: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4050-1405384012/dosbox-0.74-3&#x27;
make: *** [Makefile:324: all] Error 2</pre>

egoboo
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8fsq6zykzgf89pdk4g0wvahnkhxjgc2q-egoboo-2.7.3.tar.gz
source root is egoboo-2.7.3
setting SOURCE_DATE_EPOCH to timestamp 1242826092 of file &quot;egoboo-2.7.3/setup.txt&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Entering directory &#x27;/nix/build/nix-4050-1405384032/egoboo-2.7.3/source/enet&#x27;
gcc -Os -Iinclude   -c -o host.o host.c
make: gcc: No such file or directory
make: *** [&lt;builtin&gt;: host.o] Error 127
make: Leaving directory &#x27;/nix/build/nix-4050-1405384032/egoboo-2.7.3/source/enet&#x27;</pre>

gmu
<pre>Target device: unknown
Enabled features:

Decoders:
mpg123 enabled
Vorbis enabled
FLAC enabled
Speex enabled

Frontends:
SDL_gfx support disabled
Web frontend enabled
Log frontend enabled
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash PREFIX=\$\(out\)
Building decoders/mpg123.so from src/decoders/mpg123.c
ld: unknown option: -export-dynamic
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:204: decoders/mpg123.so] Error 1</pre>

grafx2
<pre>/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: which: command not found
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: which: command not found
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: which: command not found
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: which: command not found
Building dependencies for input.c
input.c:1650:26: error: function-like macro &#x27;SDL_VERSION_ATLEAST&#x27; is not defined
 1650 | #if defined(USE_SDL2) &amp;&amp; SDL_VERSION_ATLEAST(2, 0, 4)
      |                          ^
input.c:1661:26: error: function-like macro &#x27;SDL_VERSION_ATLEAST&#x27; is not defined
 1661 | #if defined(USE_SDL2) &amp;&amp; SDL_VERSION_ATLEAST(2, 0, 4)
      |                          ^
2 errors generated.
if [ -d ../3rdparty ] ; then make -C ../3rdparty 6502 ; fi
if [ -f ../3rdparty/6502/sources/6502.c ] ; then cp ../3rdparty/6502/sources/6502.c 6502.c ; fi
if [ -f ../3rdparty/6502/API/emulation/CPU/6502.h ] ; then cp ../3rdparty/6502/API/emulation/CPU/6502.h 6502.h ; fi
if [ -d ../3rdparty ] ; then make -C ../3rdparty recoil ; fi
if [ -f ../3rdparty/recoil-/recoil.c ] ; then cp ../3rdparty/recoil-/recoil.c recoil.c ; fi
if [ -f ../3rdparty/recoil-/recoil.h ] ; then cp ../3rdparty/recoil-/recoil.h recoil.h ; fi
make: *** No rule to make target &#x27;SDL.h&#x27;, needed by &#x27;../obj/macosx-sdl/main.o&#x27;.  Stop.
make: Leaving directory &#x27;/nix/build/nix-4050-1405384019/grafx2/src&#x27;</pre>

perlPackages.SDL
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
Files=58, Tests=3833, 179 wallclock secs ( 0.36 usr  0.14 sys + 41.61 cusr  6.90 csys = 49.01 CPU)
Result: FAIL
Failed 1/58 test programs. 1/3833 subtests failed.</pre>

trunk-recorder
<pre>[ 42%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/decode.cc.o
[ 43%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/dsp_sub.cc.o
[ 44%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/encode.cc.o
[ 44%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/imbe_vocoder.cc.o
[ 45%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/math_sub.cc.o
[ 46%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/pe_lpf.cc.o
[ 47%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/pitch_est.cc.o
[ 48%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/pitch_ref.cc.o
[ 48%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/qnt_sub.cc.o
[ 49%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/rand_gen.cc.o
[ 50%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/sa_decode.cc.o
[ 51%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/sa_encode.cc.o
[ 51%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/sa_enh.cc.o
[ 52%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/tbls.cc.o
[ 53%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/uv_synt.cc.o
[ 54%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/v_synt.cc.o
[ 55%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/v_uv_det.cc.o
[ 55%] Linking CXX shared library ../../../libgnuradio-op25_repeater.dylib
[ 55%] Built target gnuradio-op25_repeater
make: *** [Makefile:136: all] Error 2</pre>
