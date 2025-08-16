From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-0 -> 7.1.2-1
Date: Sat, 16 Aug 2025 14:55:29 +0000
Message-ID: <433249.c3193720123@nixpkgs.nixlore.dev>
In-Reply-To: <433249@nixpkgs.nixlore.dev>
References: <433249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433249#issuecomment-3193720123
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433249`
Commit: `927ef57e42bc6320f0cf9d724c3ec2fb122924cc`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 12 packages failed to build:

- coreboot-configurator
- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- gscan2pdf
- gscan2pdf.man
- millipixels
- perl538Packages.LaTeXML
- perl538Packages.LaTeXML.tex
- python312Packages.froide
- python312Packages.froide.dist
- urbanterror
- yourkit-java

  :white_check_mark: 673 packages built:

- abiword
- adapta-gtk-theme
- advi
- almanah
- apkleaks
- apkleaks.dist
- apostrophe
- arc-theme
- arx-libertatis
- asc-key-to-qr-code-gif
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- asymptote
- asymptote.doc
- asymptote.info
- asymptote.man
- asymptote.tex
- authenticator
- auto-multiple-choice
- autotrace
- avrdude
- avrdudess
- awesome
- awesome.doc
- ayu-theme-gtk
- ballerburg
- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- betterlockscreen
- bite
- blackvoxel
- blahtexml
- blahtexml.doc
- blockbench
- blockhash
- bluespec
- bluespec.doc
- bottles
- bottles-unwrapped
- breeze-hacked-cursor-theme
- btc-rpc-explorer
- budgie-backgrounds
- caesura
- calibre
- calibre-web
- calibre-web.dist
- capitaine-cursors
- catppuccin-cursors
- catppuccin-cursors.frappeBlue
- catppuccin-cursors.frappeDark
- catppuccin-cursors.frappeFlamingo
- catppuccin-cursors.frappeGreen
- catppuccin-cursors.frappeLavender
- catppuccin-cursors.frappeLight
- catppuccin-cursors.frappeMaroon
- catppuccin-cursors.frappeMauve
- catppuccin-cursors.frappePeach
- catppuccin-cursors.frappePink
- catppuccin-cursors.frappeRed
- catppuccin-cursors.frappeRosewater
- catppuccin-cursors.frappeSapphire
- catppuccin-cursors.frappeSky
- catppuccin-cursors.frappeTeal
- catppuccin-cursors.frappeYellow
- catppuccin-cursors.latteBlue
- catppuccin-cursors.latteDark
- catppuccin-cursors.latteFlamingo
- catppuccin-cursors.latteGreen
- catppuccin-cursors.latteLavender
- catppuccin-cursors.latteLight
- catppuccin-cursors.latteMaroon
- catppuccin-cursors.latteMauve
- catppuccin-cursors.lattePeach
- catppuccin-cursors.lattePink
- catppuccin-cursors.latteRed
- catppuccin-cursors.latteRosewater
- catppuccin-cursors.latteSapphire
- catppuccin-cursors.latteSky
- catppuccin-cursors.latteTeal
- catppuccin-cursors.latteYellow
- catppuccin-cursors.macchiatoBlue
- catppuccin-cursors.macchiatoDark
- catppuccin-cursors.macchiatoFlamingo
- catppuccin-cursors.macchiatoGreen
- catppuccin-cursors.macchiatoLavender
- catppuccin-cursors.macchiatoLight
- catppuccin-cursors.macchiatoMaroon
- catppuccin-cursors.macchiatoMauve
- catppuccin-cursors.macchiatoPeach
- catppuccin-cursors.macchiatoPink
- catppuccin-cursors.macchiatoRed
- catppuccin-cursors.macchiatoRosewater
- catppuccin-cursors.macchiatoSapphire
- catppuccin-cursors.macchiatoSky
- catppuccin-cursors.macchiatoTeal
- catppuccin-cursors.macchiatoYellow
- catppuccin-cursors.mochaBlue
- catppuccin-cursors.mochaDark
- catppuccin-cursors.mochaFlamingo
- catppuccin-cursors.mochaGreen
- catppuccin-cursors.mochaLavender
- catppuccin-cursors.mochaLight
- catppuccin-cursors.mochaMaroon
- catppuccin-cursors.mochaMauve
- catppuccin-cursors.mochaPeach
- catppuccin-cursors.mochaPink
- catppuccin-cursors.mochaRed
- catppuccin-cursors.mochaRosewater
- catppuccin-cursors.mochaSapphire
- catppuccin-cursors.mochaSky
- catppuccin-cursors.mochaTeal
- catppuccin-cursors.mochaYellow
- cd-hit
- chatd
- ciano
- cinnamon-screensaver
- ckan
- clevis
- clevis.man
- cobang
- conjure
- converseen
- cosmic-settings-daemon
- ctpv
- cuneiform
- cyan
- dblatexFull
- ddd
- deepin.deepin-desktop-base
- denemo
- desktopToDarwinBundle
- detect-it-easy
- diagrams-as-code
- diagrams-as-code.dist
- digikam
- discourse
- discourseAllPlugins
- disorderfs
- dmtx-utils
- docbook2odf
- domino-chain
- dvd-slideshow
- edopro
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- emojione
- enigma
- ente-desktop
- evolution
- evolution-ews
- evolutionWithPlugins
- factoriolab
- faircamp
- farge
- fastcap
- fastcap.doc
- fastfetch
- fastfetch.man
- fastqc
- fbida
- ffcast
- fgallery
- fheroes2
- fido2-manage
- fim
- find-billy
- fluffychat
- fluffychat.debug
- fluffychat.pubcache
- fontpreview
- foxtrotgps
- fped
- freedroid
- frescobaldi
- frescobaldi.dist
- froide-govplan
- froide-govplan.dist
- gancio
- gdm
- gdm.debug
- gdm.dev
- geeqie
- gemrb
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimp3 (gimp3Plugins.gimp)
- gimp3-with-plugins
- gimp3.dev (gimp3Plugins.gimp.dev)
- gimp3.devdoc (gimp3Plugins.gimp.devdoc)
- gimp3Plugins.gmic
- gimp3Plugins.lightning
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- git-cola
- git-cola.dist
- gitify
- gnome-applets
- gnome-browser-connector
- gnome-flashback
- gnome-frog
- gnome-initial-setup
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- go-away
- goattracker
- goattracker-stereo
- gogui
- gopro
- grandorgue
- gswatcher
- gzdoom
- gzdoom.doc
- hackneyed
- halftone
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- healthchecks
- hello-wayland
- hello-wayland.debug
- hikounomizu
- hmcl
- home-assistant-component-tests.devolo_home_network
- home-assistant-component-tests.fritz
- home-assistant-component-tests.fritzbox_callmonitor
- home-assistant-component-tests.unifi
- hyprpanel
- i3lock-fancy
- i3lock-pixeled
- ikiwiki
- ikiwiki-full
- imagemagick
- imagemagick.dev
- imagemagick.doc
- imagemagickBig
- imagemagickBig.dev
- imagemagickBig.doc
- imagemagick_light
- imagemagick_light.dev
- imagemagick_light.doc
- imaginary
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- imgproxy
- immich
- inkscape
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- inkscape-with-extensions
- invoice2data
- invoice2data.dist
- iso-flags
- iso-flags-png-320x240
- jadx
- joplin
- jupyter-all
- k40-whisperer
- kabeljau
- kagen
- rep (kakounePlugins.rep)
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- klipper-firmware
- klipper-flash
- kuro
- kxstitch
- lanraragi
- lemmy-ui
- libpst
- librechat
- libsForQt5.libopenshot (plasma5Packages.libopenshot)
- libwmf
- libwmf.dev
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- linux-doc
- lomiri.lomiri-gallery-app
- lsix
- lua51Packages.image-nvim
- luaPackages.image-nvim (lua52Packages.image-nvim)
- lua53Packages.image-nvim
- lua54Packages.image-nvim
- luajitPackages.image-nvim
- luajitPackages.magick
- luksmeta
- lunacy
- lyra-cursors
- m1n1
- manga-cli
- marble-shell-theme
- mars-mips
- mastodon
- mate.caja-extensions
- mate.caja-with-extensions
- mate.mate-panel-with-applets
- mate.mate-utils
- material-cursors
- matrix-gtk-theme
- mediainfo-gui
- mediawiki
- megapixels
- minizincide
- mobilizon
- mojave-gtk-theme
- movim
- mqttx
- multilockscreen
- ne
- netbeans
- netgen (python313Packages.netgen-mesher)
- netlify-cli
- nexusmods-app
- nexusmods-app-unfree
- nip2
- nixos-icons
- noteshrink
- noteshrink.dist
- noto-fonts-color-emoji
- nulloy
- numix-cursor-theme
- numix-solarized-gtk-theme
- nuweb
- obsidian
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opencloud
- openshot-qt
- openshot-qt.dist
- opentx
- optar
- otpclient
- pantheon.elementary-session-settings
- paperless-ngx
- paperless-ngx.dist
- paperwork
- paperwork.dist
- pcb
- pdf2odt
- pdfarranger
- pdfarranger.dist
- pdfmixtool
- pdfsandwich
- pdftowrite
- pdftowrite.dist
- pds
- perl538Packages.BarcodeZBar
- perl538Packages.BarcodeZBar.devdoc
- perl538Packages.Gtk3ImageView
- perl538Packages.Gtk3ImageView.devdoc
- perl538Packages.PerlMagick (perl538Packages.ImageMagick)
- perl538Packages.PerlMagick.devdoc (perl538Packages.ImageMagick.devdoc)
- perl538Packages.ImageOCRTesseract
- perl538Packages.ImageOCRTesseract.devdoc
- perlPackages.BarcodeZBar (perl540Packages.BarcodeZBar)
- perlPackages.BarcodeZBar.devdoc (perl540Packages.BarcodeZBar.devdoc)
- perlPackages.Gtk3ImageView (perl540Packages.Gtk3ImageView)
- perlPackages.Gtk3ImageView.devdoc (perl540Packages.Gtk3ImageView.devdoc)
- perlPackages.PerlMagick (perlPackages.ImageMagick)
- perlPackages.PerlMagick.devdoc (perlPackages.ImageMagick.devdoc)
- perlPackages.ImageOCRTesseract (perl540Packages.ImageOCRTesseract)
- perlPackages.ImageOCRTesseract.devdoc (perl540Packages.ImageOCRTesseract.devdoc)
- perlPackages.LaTeXML (perl540Packages.LaTeXML)
- perlPackages.LaTeXML.tex (perl540Packages.LaTeXML.tex)
- phash
- phosh
- phosh-mobile-settings
- photoprism
- php81Extensions.imagick
- php82Extensions.imagick
- php83Extensions.imagick
- php84Extensions.imagick
- pict-rs
- pidginPackages.purple-discord
- pingvin-share.backend
- pingvin-share.frontend
- plakativ
- plakativ.dist
- plata-theme
- pleroma
- pokefinder
- pop-gtk-theme
- pop-hp-wallpapers
- pop-wallpapers
- porn-vault
- portmod
- portmod.dist
- pqiv
- previewqt
- psitransfer
- pstoedit
- pstoedit.dev
- python312Packages.aiounifi
- python312Packages.aiounifi.dist
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python312Packages.matplotlib-sixel
- python312Packages.matplotlib-sixel.dist
- python312Packages.netgen-mesher
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.py-pdf-parser
- python312Packages.py-pdf-parser.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyocr
- python312Packages.pyocr.dist
- python312Packages.python-zbar
- python312Packages.python-zbar.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.pywal
- python312Packages.pywal.dist
- python312Packages.pyzbar
- python312Packages.pyzbar.dist
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.segno
- python312Packages.segno.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python312Packages.wagtail.dist
- python312Packages.wand
- python312Packages.wand.dist
- python312Packages.willow
- python312Packages.willow.dist
- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.diagrams
- python313Packages.diagrams.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.matplotlib-sixel
- python313Packages.matplotlib-sixel.dist
- python313Packages.osc-diagram
- python313Packages.osc-diagram.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.py-pdf-parser
- python313Packages.py-pdf-parser.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyocr
- python313Packages.pyocr.dist
- python313Packages.python-zbar
- python313Packages.python-zbar.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- pywal (python313Packages.pywal)
- pywal.dist (python313Packages.pywal.dist)
- python313Packages.pyzbar
- python313Packages.pyzbar.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- python313Packages.segno
- python313Packages.segno.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- python313Packages.wand
- python313Packages.wand.dist
- python313Packages.willow
- python313Packages.willow.dist
- pywal16
- pywal16.dist
- qmk
- qmk.dist
- qq
- qr-backup
- quark-goldleaf
- ranger
- ranger.dist
- ravedude
- recoverjpeg
- resnap
- rofi-screenshot
- rubyPackages.rmagick (rubyPackages_3_3.rmagick)
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_1.rmagick
- rubyPackages_3_1.ruby-vips
- rubyPackages_3_2.rmagick
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_4.rmagick
- rubyPackages_3_4.ruby-vips
- serious-sam-classic
- serious-sam-classic-vulkan
- sgfutils
- sgt-puzzles
- sgt-puzzles-mobile
- shadershark
- sharkey
- shipwright
- shutter
- signal-desktop
- signal-desktop-bin
- signaturepdf
- sitespeed-io
- skribilo
- snapweb
- solfege
- sparrow
- sturmflut
- styluslabs-write
- supergee
- swaylock-fancy
- switcheroo
- synfigstudio
- system76-wallpapers
- systeroid
- t-rec
- tang
- tang.man
- tango-icon-theme
- tests.pkg-config.defaultPkgConfigPackages.ImageMagick
- tests.pkg-config.defaultPkgConfigPackages.MagickWand
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- themechanger
- timelapse-deflicker
- tinygo
- tokyonight-gtk-theme
- toppler
- ttygif
- tuxpaint
- twitter-color-emoji
- ueberzugpp
- unbook
- urn-timer
- usbview
- ut1999
- utsushi
- variety
- variety.dist
- vcs
- vcv-rack
- vimPlugins.image-nvim
- vimix-cursors
- vimix-gtk-themes
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- visp
- volantes-cursors
- walker
- wallust
- warp
- waveterm
- weka
- whatsapp-emoji-font
- wifi-qr
- wifi-qr.man
- win2xcur
- win2xcur.dist
- windowmaker
- wl-color-picker
- wpa_supplicant_gui
- wpgtk
- wpgtk.dist
- wv
- xfce.xfce4-icon-theme
- xfig
- xnconvert
- xnviewmp
- xscast
- yazi
- yosys-bluespec
- ytfzf
- yunfaavatar
- zbar
- zbar.dev
- zbar.doc
- zbar.lib
- zbar.man
- zipline

---

Error logs: `aarch64-linux`

froide
<pre>checking for references to /build/ in /nix/store/5fk5gl3calg88ac81as8cjsd1nnssxd0-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/5fk5gl3calg88ac81as8cjsd1nnssxd0-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/7z7zi55hb1kck2sm4jx0sbcbwcmajyrh-bash-5.3p0/bin/bash -e to #!/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/vwvgyinbmk23bz2paz3szlkar7ckz3bp-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

gscan2pdf
<pre>
t/90_MANIFEST.t ............................... skipped: Need the git repository to compare the MANIFEST.
t/91_critic.t .................................

t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
t/99_pod.t ....................................
t/99_pod.t .................................... 1/28

t/99_pod.t .................................... ok

Test Summary Report
-------------------
t/1601_import_DjVu.t                        (Wstat: 65280 (exited 255) Tests: 12 Failed: 1)
  Failed test:  12
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 11 tests but ran 12.
Files=244, Tests=1187, 885 wallclock secs ( 1.30 usr  0.99 sys + 308.96 cusr 136.47 csys = 447.72 CPU)
Result: FAIL
Failed 1/244 test programs. 1/1187 subtests failed.
make: *** [Makefile:940: test_dynamic] Error 255</pre>

millipixels
<pre>[19/36] Compiling C object test_quickpreview.p/camera.c.o
../camera.c:22:1: warning: conflicting types for 'mp_pixel_format_to_str' due to enum/integer mismatch; have 'const char *(uint32_t)' {aka 'const char *(unsigned int)'} [-Wenum-int-mismatch]
   22 | mp_pixel_format_to_str(uint32_t pixel_format)
      | ^~~~~~~~~~~~~~~~~~~~~~
In file included from ../camera.c:1:
../camera.h:35:13: note: previous declaration of 'mp_pixel_format_to_str' with type 'const char *(MPPixelFormat)'
   35 | const char *mp_pixel_format_to_str(MPPixelFormat pixel_format);
      |             ^~~~~~~~~~~~~~~~~~~~~~
[20/36] Compiling C object millipixels-camera-test.p/camera.c.o
../camera.c:22:1: warning: conflicting types for 'mp_pixel_format_to_str' due to enum/integer mismatch; have 'const char *(uint32_t)' {aka 'const char *(unsigned int)'} [-Wenum-int-mismatch]
   22 | mp_pixel_format_to_str(uint32_t pixel_format)
      | ^~~~~~~~~~~~~~~~~~~~~~
In file included from ../camera.c:1:
../camera.h:35:13: note: previous declaration of 'mp_pixel_format_to_str' with type 'const char *(MPPixelFormat)'
   35 | const char *mp_pixel_format_to_str(MPPixelFormat pixel_format);
      |             ^~~~~~~~~~~~~~~~~~~~~~
[21/36] Compiling C object millipixels.p/main.c.o
[22/36] Compiling C++ object millipixels-camera-test.p/src_libcam.cpp.o
[23/36] Compiling C++ object test_quickpreview.p/src_libcam.cpp.o
ninja: build stopped: subcommand failed.</pre>

python312Packages.froide
<pre>checking for references to /build/ in /nix/store/j3agk0ap1mbsdn7y2pn0qwpck5861p6l-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/j3agk0ap1mbsdn7y2pn0qwpck5861p6l-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/7z7zi55hb1kck2sm4jx0sbcbwcmajyrh-bash-5.3p0/bin/bash -e to #!/nix/store/4k1n9qx7di8k7p2fq14phwhw9bzdfzki-python3-3.12.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/vwvgyinbmk23bz2paz3szlkar7ckz3bp-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

urbanterror
<pre>    -funroll-loops
    -fomit-frame-pointer

  Output:
    build/release-linux-aarch64/Quake3-UrT-Ded.aarch64
    build/release-linux-aarch64/Quake3-UrT.aarch64

make[2]: Entering directory '/build/urbanterror-source'
DED_CC code/server/sv_bot.c
In file included from code/server/../qcommon/q_shared.h:120,
                 from code/server/server.h:24,
                 from code/server/sv_bot.c:24:
code/server/../qcommon/q_platform.h:272:2: error: #error "Architecture not supported"
  272 | #error "Architecture not supported"
      |  ^~~~~
make[2]: *** [Makefile:1765: build/release-linux-aarch64/ded/sv_bot.o] Error 1
make[2]: Leaving directory '/build/urbanterror-source'
make[1]: *** [Makefile:1000: targets] Error 2
make[1]: Leaving directory '/build/urbanterror-source'
make: *** [Makefile:977: release] Error 2</pre>
