From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb-compat-0_1: 0.1.8 -> 0.1.9
Date: Thu, 26 Nov 2026 12:52:38 +0000
Message-ID: <589636.c7192577502@nixpkgs.nixlore.dev>
In-Reply-To: <589636@nixpkgs.nixlore.dev>
References: <589636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589636#issuecomment-7192577502
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589636 --extra-nixpkgs-config '{ allowUnfree = false; }'`
Commit: `b357230f4fad4d1ec41353ad2846ec758076de91`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- animeko
- haskellPackages.bindings-hamlib
- haskellPackages.bindings-libftdi
- openwebrx
- mobsf

  ⏩ 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  ❌ 3 packages failed to build:

- humility
- jtdx
- diffoscope

  ✅ 206 packages built:

- _0xffff
- bootloadhid
- calamares
- arduino-core-unwrapped
- arduino
- arduino-core
- cubicsdr
- rizinPlugins.jsdec (cutterPlugins.jsdec)
- direwolf
- ardopc
- blueman
- domoticz
- dump1090-fa
- dumpvdl2
- dumphfdl
- elf2nucleus
- fldigi
- fm-tune
- direwolf-unstable
- ftx-prog
- fujprog
- g15daemon
- audacious
- abracadabra
- audacious-plugins
- gnuradioMinimal
- cutter
- cutterPlugins.rz-ghidra
- calamares-nixos
- gnuradioPackages.fosphor
- gnuradio
- golden-cheetah
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.bladeRF
- gqrx-portaudio
- gr-dect2
- gnss-sdr
- gqrx
- gqrx-gr-audio
- grub2 (grub2_light)
- grub2_pvgrub_image
- grub2_pvhgrub_image
- grub2_xen
- grub2_xen_pvh
- hamlib (hamlib_3)
- hamlib_4
- grub2_efi
- grub2_ieee1275
- iaito
- ifdnfc
- indi-3rdparty.indi-limesdr
- infnoise
- inspectrum
- jpilot
- js8call
- indi-full
- gnuradioPackages.osmosdr
- klog
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- haskellPackages.nfc
- avrdude
- dvdstyler
- golden-cheetah-bin
- freedv
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- kodiPackages.orftvthek
- lcdproc
- libacr38u
- libfreefare
- libftdi
- liblapin
- kstars
- libusb-compat-0_1
- limesuite
- libnfc
- lirc (python314Packages.lirc)
- limesuiteWithGui
- mfcuk
- mfoc-hardnested
- mfoc
- micronucleus
- mspdebug
- obex_data_server
- obexd
- obexftp
- octavePackages.arduino
- openct
- openobex
- kodiPackages.libretro-2048
- os-prober
- paprefs
- pilot-link
- pulseaudioFull
- go-away
- apkleaks
- python313Packages.lirc
- kodiPackages.libretro-fuse
- python313Packages.rzpipe
- python313Packages.r2pipe
- python314Packages.r2pipe
- python313Packages.seabreeze
- python314Packages.seabreeze
- python314Packages.soapysdr
- python314Packages.rzpipe
- python314Packages.soapysdr-with-plugins
- qlog
- qradiolink
- qsstv
- python313Packages.soapysdr-with-plugins
- radare2
- python313Packages.soapysdr
- jadx
- rizin
- rizinPlugins.rz-ghidra
- kodiPackages.libretro-nestopia
- rtl_433
- kodiPackages.libretro-mgba
- rhythmbox
- sdr-j-fm
- sbclPackages.cl-libusb
- sbclPackages.libusb-ffi
- rosegarden
- sispmctl
- sixpair
- soapyairspy
- soapyaudio
- soapybladerf
- soapyhackrf
- soapyplutosdr
- sdrpp
- soapyremote
- soapyrtlsdr
- soapysdr
- soapysdr-with-plugins
- soapyuhd
- srsran
- suscan
- sdrangel
- sigdigger
- teensy-loader-cli
- opentx
- klipper-firmware
- taler-mdb
- kodiPackages.libretro-gw
- tests.pkg-config.defaultPkgConfigPackages.SoapySDR
- klipper-flash
- tinygo
- tlf
- trunk-recorder
- urh
- urjtag
- vsmartcard-pcsc-relay
- webos.novacomd
- welle-io
- timeshift
- wishbone-tool
- wmbusmeters
- woeusb
- wsjtx
- wsjtz
- quark-engine
- xc3sprog
- xine-ui
- xpwn
- woeusb-ng
- zaparoo
- ravedude
- x11docker
- qmk
- xpra
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---

Error logs: `x86_64-linux`

humility
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (789) panicked at /build/humility-0-unstable-2025-02-25-vendor/source-registry-0/zstd-sys-2.0.8+zstd.1.5.5/build.rs:46:10:
  Can&#x27;t probe for zstd in pkg-config: `PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=&quot;1&quot; PKG_CONFIG_ALLOW_SYSTEM_LIBS=&quot;1&quot; PKG_CONFIG_PATH=&quot;/nix/store/k4nzzrajrmww65lxxjj79mvdrdl7cqwj-libusb-1.0.30-dev/lib/pkgconfig:/nix/store/6kbrsk17rg58gkjwhxwi902m1jgg94kz-systemd-minimal-libs-262.2-dev/lib/pkgconfig:/nix/store/6kbrsk17rg58gkjwhxwi902m1jgg94kz-systemd-minimal-libs-262.2-dev/share/pkgconfig:/nix/store/ppg9bh8nn104623r68hlszzzzaphj1v0-libftdi-0.20/lib/pkgconfig:/nix/store/dkh85ndsa7izi03jd3qyiw6xnksyz4s2-libusb-compat-0.1.9-dev/lib/pkgconfig&quot; &quot;pkg-config&quot; &quot;--static&quot; &quot;--libs&quot; &quot;--cflags&quot; &quot;libzstd&quot;` did not exit successfully: exit status: 1
  error: could not find system library &#x27;libzstd&#x27; required by the &#x27;zstd-sys&#x27; crate

  --- stderr
  Package libzstd was not found in the pkg-config search path.
  Perhaps you should add the directory containing `libzstd.pc&#x27;
  to the PKG_CONFIG_PATH environment variable
  No package &#x27;libzstd&#x27; found

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

jtdx
<pre>  758 |       CALL SPLIT(ET2(2),PJD(3))
      |                                                                        1
Error: Missing actual argument &#x27;pos&#x27; in call to &#x27;split&#x27; at (1)
/build/jtdx-2a0e2be/lib/jplsubs.f:761:72:

  761 |       CALL SPLIT(PJD(2),PJD(3))
      |                                                                        1
Error: Missing actual argument &#x27;pos&#x27; in call to &#x27;split&#x27; at (1)
make[2]: *** [CMakeFiles/wsjt_fort.dir/build.make:1921: CMakeFiles/wsjt_fort.dir/lib/jplsubs.f.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 39%] Building CXX object CMakeFiles/wsjt_qt.dir/SampleDownloader/Directory.cpp.o
make[1]: *** [CMakeFiles/Makefile2:408: CMakeFiles/wsjt_fort.dir/all] Error 2
[ 40%] Building CXX object CMakeFiles/wsjt_qt.dir/SampleDownloader/FileNode.cpp.o
[ 40%] Building CXX object CMakeFiles/wsjt_qt.dir/SampleDownloader/RemoteFile.cpp.o
[ 40%] Building CXX object CMakeFiles/wsjt_qt.dir/DisplayManual.cpp.o
[ 40%] Building CXX object CMakeFiles/wsjt_qt.dir/FrequencyDelegate.cpp.o
[ 40%] Building CXX object CMakeFiles/wsjt_qt.dir/FrequencyDeltaDelegate.cpp.o
[ 40%] Linking CXX static library libwsjt_qt.a
[ 40%] Built target wsjt_qt
make: *** [Makefile:159: all] Error 2</pre>

diffoscope
<pre>        if not hasattr(HiFile, &quot;hi_version&quot;):
            try:
                with profile(&quot;command&quot;, &quot;ghc&quot;):
                    output = our_check_output([&quot;ghc&quot;, &quot;--numeric-version&quot;])
            except (OSError, subprocess.CalledProcessError):
                HiFile.hi_version = None
                logger.debug(&quot;Unable to read GHC version&quot;)
            else:
&gt;               major, minor, patch = [
                ^^^^^^^^^^^^^^^^^^^
                    int(x) for x in output.decode(&quot;utf-8&quot;).strip().split(&quot;.&quot;)
                ]
E               ValueError: too many values to unpack (expected 3, got 4)

diffoscope/comparators/haskell.py:89: ValueError
=========================== short test summary info ============================
ERROR tests/comparators/test_haskell.py::test_identification - ValueError: too many values to unpack (expected 3, got 4)
ERROR tests/comparators/test_haskell.py::test_no_differences - ValueError: too many values to unpack (expected 3, got 4)
ERROR tests/comparators/test_haskell.py::test_diff - ValueError: too many values to unpack (expected 3, got 4)
= 753 passed, 38 skipped, 6 deselected, 1 xfailed, 2 xpassed, 3 errors in 41.16s =</pre>
