From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: 2.5.32 -> 2.5.33
Date: Thu, 01 Jan 2026 12:20:21 +0000
Message-ID: <453560.c3703640593@nixpkgs.nixlore.dev>
In-Reply-To: <453560@nixpkgs.nixlore.dev>
References: <453560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453560#issuecomment-3703640593
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453560`
Commit: `5c6c43c90f47b150469586c77d774ee96e3fbed1`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- chatty
- gnome-recipes
- libgdata
- libgdata.dev
- libgdata.installedTests
- perl538Packages.ImageSane
- perl540Packages.ImageSane
- xfce.xfce4-settings

  :x: 11 packages failed to build:

- epkowa
- fbida
- fgallery
- geeqie
- gscan2pdf
- gscan2pdf.man
- sane-frontends
- wineWowPackages.yabridge
- xsane
- yabridge
- yabridgectl

  :white_check_mark: 349 packages built:

- adapta-gtk-theme
- almanah
- ankama-launcher
- ansel
- astal.mpris
- ayatana-indicator-datetime
- ayatana-indicator-session
- bottles
- bubblemail
- bubblemail.dist
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-session
- budgie-session.debug
- budgie-session.man
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- calls
- calls.devdoc
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-control-center
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- cinnamon-settings-daemon.dev
- clementine
- collabora-online
- colord
- colord-gtk
- colord-gtk.dev
- colord-gtk.devdoc
- colord-gtk4
- colord-gtk4.dev
- colord-gtk4.devdoc
- colord.dev
- colord.devdoc
- colord.installedTests
- colord.man
- darktable
- diffoscope
- diffoscope.dist
- diffoscope.man
- digikam
- endeavour
- entangle
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- exactaudiocopy
- folks
- folks.dev
- folks.devdoc
- gImageReader
- gImageReader-qt
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-color-manager
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-settings-daemon
- gnome-settings-daemon46 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gotenberg
- gotenberg.hyphen
- gphoto2
- gphoto2fs
- grilo-plugins
- gvfs
- gvfs.debug
- haskellPackages.bindings-sane
- haskellPackages.bindings-sane.doc
- hplip
- hplipWithPlugin
- hyprpanel
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- indi-3rdparty.indi-gphoto
- indi-full-nonfree
- iscc
- kdePackages.kamera
- kdePackages.kamera.debug
- kdePackages.kamera.dev
- kdePackages.kamera.devtools
- kdePackages.kolourpaint
- kdePackages.kolourpaint.debug
- kdePackages.kolourpaint.dev
- kdePackages.kolourpaint.devtools
- kdePackages.ksanecore
- kdePackages.ksanecore.debug
- kdePackages.ksanecore.dev
- kdePackages.ksanecore.devtools
- kdePackages.libksane
- kdePackages.libksane.debug
- kdePackages.libksane.dev
- kdePackages.libksane.devtools
- kdePackages.skanlite
- kdePackages.skanlite.debug
- kdePackages.skanlite.dev
- kdePackages.skanlite.devtools
- kdePackages.skanpage
- kdePackages.skanpage.debug
- kdePackages.skanpage.dev
- kdePackages.skanpage.devtools
- libgphoto2
- libinsane
- libinsane.dev
- libinsane.devdoc
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- lutris
- lutris-free
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- manga-cli
- marble-shell-theme
- masterpdfeditor
- masterpdfeditor4
- matrix-gtk-theme
- mojave-gtk-theme
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
- naps2
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- ns-usbloader
- ocrfeeder
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opentrack
- pantheon-tweaks
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-tasks
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- paperless-ngx
- paperless-ngx.dist
- paperwork
- paperwork.dist
- pdfarranger
- pdfarranger.dist
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudio2024
- pdfstudioviewer
- perlPackages.ImageSane
- perlPackages.ImageSane.devdoc
- phoc
- phosh
- phosh-mobile-settings
- photoprism
- pipelight
- pix
- plakativ
- plakativ.dist
- planify
- plasticity
- playonlinux
- python312Packages.gphoto2
- python312Packages.gphoto2.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.sane
- python312Packages.sane.dist
- python313Packages.gphoto2
- python313Packages.gphoto2.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.sane
- python313Packages.sane.dist
- q4wine
- qstopmotion
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- sane-airscan
- sane-backends
- sane-backends.doc
- sane-backends.man
- scanbd
- shotwell
- simple-scan
- slushload
- streamcontroller
- swaynotificationcenter
- synthesia
- tellico
- themechanger
- tokyonight-gtk-theme
- totem
- unoconv
- utsushi
- valent
- vimix-gtk-themes
- vinegar
- vkd3d
- vkd3d-proton
- vkd3d-proton.dev
- vkd3d.dev
- vkd3d.lib
- vtfedit
- winbox (winbox3)
- wine (winePackages.full, winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64 (wine64Packages.full, wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
- wine64Packages.wayland
- wine64Packages.waylandFull
- winePackages.base (winePackages.stable)
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- winePackages.wayland
- wineWow64Packages.base (wineWow64Packages.stable)
- wineWow64Packages.full (wineWow64Packages.stableFull)
- wineWow64Packages.staging
- wineWow64Packages.stagingFull
- wineWow64Packages.unstable
- wineWow64Packages.unstableFull
- wineWow64Packages.wayland
- wineWow64Packages.waylandFull
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- wineWowPackages.wayland
- wineWowPackages.waylandFull
- wineasio
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk
- xiccd

---

Error logs: `x86_64-linux`

epkowa
<pre>/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..  -DPIC -DPKGDATADIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/share/iscan-data\&quot; -DMODELDATADIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/share/iscan-data/device\&quot; -DPKGLIBDIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/lib/iscan\&quot; -DPKGLOCALSTATEDIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/var/lib/iscan\&quot; -DSYSCONFDIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/etc\&quot; -DENABLE_DEBUG=1 -DMSG_MODULE=\&quot;epkowa\&quot; -I.. -DBACKEND_NAME=epkowa  -fPIC -g -O2 -c -o libsane_epkowa_la-backend.lo `test -f &#x27;backend.c&#x27; || echo &#x27;./&#x27;`backend.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -DPIC -DPKGDATADIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/share/iscan-data\&quot; -DMODELDATADIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/share/iscan-data/device\&quot; -DPKGLIBDIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/lib/iscan\&quot; -DPKGLOCALSTATEDIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/var/lib/iscan\&quot; -DSYSCONFDIR=\&quot;/nix/store/pw8n51rv0ksbisb8kx7r6frsmmf9bpln-iscan-2.30.4-2/etc\&quot; -DENABLE_DEBUG=1 -DMSG_MODULE=\&quot;epkowa\&quot; -I.. -DBACKEND_NAME=epkowa -fPIC -g -O2 -c backend.c  -fPIC -DPIC -o .libs/libsane_epkowa_la-backend.o
In file included from list.h:71,
                 from cfg-obj.h:76,
                 from backend.c:80:
defines.h:37:3: error: cannot use keyword &#x27;false&#x27; as enumeration constant
   37 |   false = 0,
      |   ^~~~~
defines.h:37:3: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
defines.h:39:3: error: expected &#x27;;&#x27;, identifier or &#x27;(&#x27; before &#x27;bool&#x27;
   39 | } bool;
      |   ^~~~
defines.h:39:3: warning: useless type name in empty declaration
make[3]: *** [Makefile:825: libsane_epkowa_la-backend.lo] Error 1
make[3]: Leaving directory &#x27;/build/iscan-2.30.4/backend&#x27;
make[2]: *** [Makefile:840: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/iscan-2.30.4/backend&#x27;
make[1]: *** [Makefile:448: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/iscan-2.30.4&#x27;
make: *** [Makefile:377: all] Error 2</pre>

fbida
<pre>      |              ^~~~~~~~~~~~~~~~~~~
genthumbnail.c:142:9: error: too many arguments to function &#x27;jpeg_write_scanlines&#x27;; expected 0, have 3
  142 |         jpeg_write_scanlines(&amp;thc.dst, (void*)ida_image_scanline(img, i), 1);
      |         ^~~~~~~~~~~~~~~~~~~~ ~~~~~~~~
jpeg/62/jpeglib.h:938:20: note: declared here
  938 | EXTERN(JDIMENSION) jpeg_write_scanlines JPP((j_compress_ptr cinfo,
      |                    ^~~~~~~~~~~~~~~~~~~~
genthumbnail.c:144:5: error: too many arguments to function &#x27;jpeg_finish_compress&#x27;; expected 0, have 1
  144 |     jpeg_finish_compress(&amp;(thc.dst));
      |     ^~~~~~~~~~~~~~~~~~~~ ~~~~~~~~~~
jpeg/62/jpeglib.h:941:14: note: declared here
  941 | EXTERN(void) jpeg_finish_compress JPP((j_compress_ptr cinfo));
      |              ^~~~~~~~~~~~~~~~~~~~
genthumbnail.c:145:5: error: too many arguments to function &#x27;jpeg_destroy_compress&#x27;; expected 0, have 1
  145 |     jpeg_destroy_compress(&amp;(thc.dst));
      |     ^~~~~~~~~~~~~~~~~~~~~ ~~~~~~~~~~
jpeg/62/jpeglib.h:905:14: note: declared here
  905 | EXTERN(void) jpeg_destroy_compress JPP((j_compress_ptr cinfo));
      |              ^~~~~~~~~~~~~~~~~~~~~
make: *** [mk/Compile.mk:60: genthumbnail.o] Error 1</pre>

sane-frontends
<pre>      |             ^~~
      |             |
      |             u_char * {aka unsigned char *}
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h:65:1: note: expected &#x27;char *&#x27; but argument is of type &#x27;u_char *&#x27; {aka &#x27;unsigned char *&#x27;}
   65 | __NTH (snprintf (char *__restrict __s, size_t __n,
      | ^~~~~
preview.c:825:14: warning: pointer targets in passing argument 1 of &#x27;gsg_error&#x27; differ in signedness [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-pointer-sign-Wpointer-sign8;;]
  825 |   gsg_error (buf);
      |              ^~~
      |              |
      |              u_char * {aka unsigned char *}
gtkglue.h:99:32: note: expected &#x27;gchar *&#x27; {aka &#x27;char *&#x27;} but argument is of type &#x27;u_char *&#x27; {aka &#x27;unsigned char *&#x27;}
   99 | extern void gsg_error (gchar * error_message);
      |                        ~~~~~~~~^~~~~~~~~~~~~
gtkglue.c: In function &#x27;panel_build&#x27;:
gtkglue.c:1010:9: warning: &#x27;__builtin_strncpy&#x27; specified bound 256 equals destination size [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation8;;]
 1010 |         strncpy (title, opt-&gt;title, sizeof (title));
      |         ^
make[1]: Leaving directory &#x27;/build/sane-frontends-1.0.14/src&#x27;
make: *** [Makefile:78: all-recursive] Error 1</pre>

wineWowPackages.yabridge
<pre>  -I/build/wine-9.21/include/msvcrt -D_UCRT -D__WINESRC__ -D__WINE_PE_BUILD -Wall \
  -fno-strict-aliasing -Wdeclaration-after-statement -Wempty-body -Wignored-qualifiers -Winit-self \
  -Wno-packed-not-aligned -Wshift-overflow=2 -Wstrict-prototypes -Wtype-limits \
  -Wunused-but-set-parameter -Wvla -Wwrite-strings -Wpointer-arith -Wlogical-op -Wabsolute-value \
  -Wenum-conversion -Wno-misleading-indentation -Wformat-overflow -Wnonnull -mcx16 -mcmodel=small \
  -gdwarf-4 -g -O2
/build/wine-9.21/programs/winhlp32/macro.h:29:21: warning: declaration does not declare anything
   29 |   BOOL          bool;
      |                     ^
make: *** [Makefile:329809: programs/winhlp32/x86_64-windows/hlpfile.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from /build/wine-9.21/programs/winhlp32/winhelp.h:40,
                 from /build/wine-9.21/programs/winhlp32/winhelp.c:36:
/build/wine-9.21/programs/winhlp32/macro.h:29:17: error: two or more data types in declaration specifiers
   29 |   BOOL          bool;
      |                 ^~~~
/build/wine-9.21/programs/winhlp32/macro.h:29:21: warning: declaration does not declare anything
   29 |   BOOL          bool;
      |                     ^
make: *** [Makefile:329918: programs/winhlp32/x86_64-windows/winhelp.o] Error 1</pre>
