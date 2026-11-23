From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxfont_1: drop
Date: Mon, 23 Nov 2026 16:09:48 +0000
Message-ID: <592142.c7106706614@nixpkgs.nixlore.dev>
In-Reply-To: <592142@nixpkgs.nixlore.dev>
References: <592142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592142#issuecomment-7106706614
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592142`
Commit: `2f4297d86625bddf37384f7946a4280b1f360ac4`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- libxfont_1

  ❌ 4 packages failed to build:

- haskellPackages.taffybar
- scantpaper
- selinux-sandbox (selinuxPackages.selinux-sandbox)
- taffybar

  ✅ 205 packages built:

- bamf
- frame
- geis
- cine
- gdm
- adapta-gtk-theme
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnome-panel
- gnome-flashback
- grail
- gnome-browser-connector
- gnomeExtensions.gsconnect
- gnome-control-center
- castero
- gnomeExtensions.easyScreenCast
- gnome-initial-setup
- crowbar
- gnome-panel-with-modules
- gnome-applets
- herbstluftwm
- eyewitness
- i3
- jibri
- i3-balance-workspace
- i3-swallow
- hydrus
- i3-layout-manager
- autotiling
- kitti3
- budgie-desktop
- budgie-user-indicator-redux
- i3-wk-switch
- budgie-desktop-with-plugins
- i3altlayout
- i3a
- i3-resurrect
- flashfocus
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-control-center
- budgie-analogue-clock-applet
- klipperscreen
- cinnamon
- linuxPackages_xanmod_stable.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_stable.virtualboxGuestAdditions, linuxPackages_xanmod_latest.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- jellyfin-mpv-shim
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_3.virtualboxGuestAdditions)
- mutter
- mutter48 (pantheon.mutter)
- cinnamon-gsettings-overrides
- muffin
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- solaar (logitech-udev-rules)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- nwg-wrapper
- lxqt.lxqt-config
- normcap
- pantheon.gala
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-monitor
- pantheon.switchboard-plug-mouse-touchpad
- nwg-displays
- pantheon.wingpanel
- pantheon.switchboard-plug-power
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-security-privacy
- lutris-unwrapped
- pantheon.wingpanel-indicator-bluetooth
- pantheon.switchboard-plug-bluetooth
- pantheon.elementary-gsettings-schemas
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-nightlight
- marble-shell-theme
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-keyboard
- pantheon.switchboard-plug-pantheon-shell
- nemu
- pantheon.wingpanel-indicator-sound
- pantheon-tweaks
- pantheon.wingpanel-indicator-datetime
- pantheon.switchboard-with-plugs
- phoc
- perlPackages.OpenGL (perl5Packages.OpenGL)
- pantheon.wingpanel-applications-menu
- cinnamon-screensaver
- plank
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- plex-mpv-shim
- ledfx
- polybarFull
- phosh
- phosh-mobile-settings
- perlPackages.PDL (perl5Packages.PDL)
- powerline (python314Packages.powerline)
- phrog
- python314Packages.i3ipc
- nwg-panel
- python314Packages.mss
- python314Packages.mpv
- python314Packages.nodriver
- python314Packages.py3status
- python314Packages.pyscreenshot
- python314Packages.pytest-xvfb
- python314Packages.pyvirtualdisplay
- python314Packages.qtile-bonsai
- python314Packages.qtile-extras
- python314Packages.vncdotool
- raiseorlaunch
- python314Packages.nocturne
- kdePackages.plasma-desktop
- kdePackages.plasma-setup
- sway-contrib.inactive-windows-transparency
- python313Packages.pyvirtualdisplay
- python313Packages.pytest-xvfb
- python313Packages.mss
- python313Packages.pyscreenshot
- tigervnc
- kdePackages.kdeplasma-addons
- python313Packages.mpv
- python313Packages.vncdotool
- sway-assign-cgroups
- sx
- xdummy
- xf86-input-evdev
- vncdotool
- xf86-input-libinput
- xf86-input-synaptics
- python313Packages.nodriver
- xf86-input-void
- xf86-input-wacom
- xf86-input-joystick
- xf86-video-apm
- xf86-video-ark
- xf86-video-ast
- xf86-video-ati
- xf86-video-chips
- xf86-video-cirrus
- xf86-video-dummy
- xf86-video-fbdev
- xf86-video-geode
- xf86-video-i128
- xf86-video-i740
- xf86-video-intel
- python313Packages.nocturne
- xf86-video-neomagic
- xf86-video-nested
- xf86-video-nouveau
- xf86-video-nv
- xf86-video-omap
- xf86-input-vmmouse
- tokyonight-gtk-theme
- xf86-video-r128
- xf86-video-s3virge
- python313Packages.i3ipc
- python313Packages.powerline
- xf86-video-sis
- xf86-video-sisusb
- xf86-video-suncg6
- themechanger
- xf86-video-sunleo
- xf86-video-tdfx
- xf86-video-trident
- xf86-video-v4l
- xf86-video-vbox
- xf86-video-vesa
- xf86-video-vmware
- xf86-video-voodoo
- plasma-panel-colorizer
- xinit
- xf86-video-mga
- xorg-server
- xf86-video-siliconmotion
- xf86-video-openchrome
- xkb-switch-i3
- rimsort
- vdrPlugins.softhddevice
- xf86-video-amdgpu
- xf86-video-savage
- xrdp
- python313Packages.py3status
- plasma-panel-spacer-extended
- xf86-video-qxl
- xf86-video-sunffb
- x2goserver
- wingpanel-indicator-namarupa
- xfce4-settings
- python313Packages.qtile-bonsai
- python313Packages.qtile-extras
- xpra
- x11docker
- sitespeed-io
- xpraWithNvenc
- owocr
- lutris
- lutris-free

---

haskellPackages.taffybar
<pre>tore/ns4iwrx8zp27riwibblhr4ff0rscqcxb-krb5-1.22.3-lib/lib --extra-include-dirs=/nix/store/6yg8mk2fj4cl5lvwqbxllw0nnsiyk7ar-nghttp2-1.70.0-dev/include --extra-lib-dirs=/nix/store/6yg8mk2fj4cl5lvwqbxllw0nnsiyk7ar-nghttp2-1.70.0-dev/lib --extra-lib-dirs=/nix/store/d13gwzg3lwha2vp1gmkmx05xr75ar1ym-nghttp2-1.70.0-lib/lib --extra-include-dirs=/nix/store/ws4haqixzyji2mi4zbs0xkh2ffwj3m7f-nghttp3-1.19.0-dev/include --extra-lib-dirs=/nix/store/ws4haqixzyji2mi4zbs0xkh2ffwj3m7f-nghttp3-1.19.0-dev/lib --extra-lib-dirs=/nix/store/866jqp0asaxp6sgn95jd244s6jg71cq2-nghttp3-1.19.0/lib --extra-include-dirs=/nix/store/8jjfbbr18q9hd8f49xp2rg7yip6ddn70-ngtcp2-1.26.0-dev/include --extra-lib-dirs=/nix/store/8jjfbbr18q9hd8f49xp2rg7yip6ddn70-ngtcp2-1.26.0-dev/lib --extra-lib-dirs=/nix/store/r23qsbps4sb87yqai9sq79na88bk2rld-ngtcp2-1.26.0/lib --extra-include-dirs=/nix/store/v51r5a6xdd7zlh9w2j9bhfa6bbq5zbmc-libidn2-2.3.8-dev/include --extra-lib-dirs=/nix/store/v51r5a6xdd7zlh9w2j9bhfa6bbq5zbmc-libidn2-2.3.8-dev/lib --extra-lib-dirs=/nix/store/b595iz5p53fs9lgf9204vrcmis10b2pp-libidn2-2.3.8/lib --extra-include-dirs=/nix/store/vc98iv5rdiywz5whyjk68mnhnha1yfdk-libpsl-0.23.3-dev/include --extra-lib-dirs=/nix/store/vc98iv5rdiywz5whyjk68mnhnha1yfdk-libpsl-0.23.3-dev/lib --extra-lib-dirs=/nix/store/3ma8m34s3af5azc8jc6dpl6dgqscylja-libpsl-0.23.3/lib --extra-include-dirs=/nix/store/52k97im1l1c51pwfayfskjrlh04jbszb-libssh2-1.11.1-dev/include --extra-lib-dirs=/nix/store/52k97im1l1c51pwfayfskjrlh04jbszb-libssh2-1.11.1-dev/lib --extra-lib-dirs=/nix/store/1nlgh3gk1lyn59d1zcw71ksp0x2a15ih-libssh2-1.11.1/lib --extra-lib-dirs=/nix/store/2lqi7mplj6pnns70jgc17wlx8smj20zn-curl-8.23.0/lib --extra-include-dirs=/nix/store/3a8r5vpqbjwy8vbhchf4xc37cfj16my1-lz4-1.10.0-dev/include --extra-lib-dirs=/nix/store/3a8r5vpqbjwy8vbhchf4xc37cfj16my1-lz4-1.10.0-dev/lib --extra-lib-dirs=/nix/store/hx5r3zg73amm5xdw4wjqnyxp9lls3n7z-lz4-1.10.0-lib/lib --extra-include-dirs=/nix/store/266k10yfrmyhfwljpdkjdcdznjfghgjl-elfutils-0.195-dev/include --extra-lib-dirs=/nix/store/266k10yfrmyhfwljpdkjdcdznjfghgjl-elfutils-0.195-dev/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-include-dirs=/nix/store/b0qrfhrryz16lxz89bzf21914p623bn7-cryptsetup-2.8.8-dev/include --extra-lib-dirs=/nix/store/b0qrfhrryz16lxz89bzf21914p623bn7-cryptsetup-2.8.8-dev/lib --extra-include-dirs=/nix/store/wyyfr4ky8lx2sa7jwsypg33b081i53l6-lvm2-2.03.41-dev/include --extra-lib-dirs=/nix/store/wyyfr4ky8lx2sa7jwsypg33b081i53l6-lvm2-2.03.41-dev/lib --extra-lib-dirs=/nix/store/4akplfa94s204l1m2n6kkw6vq1mz0bj0-lvm2-2.03.41-lib/lib --extra-include-dirs=/nix/store/axvi20plyzrisc8x6kfvlgqs2x55qy46-json-c-0.19-dev/include --extra-lib-dirs=/nix/store/axvi20plyzrisc8x6kfvlgqs2x55qy46-json-c-0.19-dev/lib --extra-lib-dirs=/nix/store/bmhx38jz4h08xx7np70i6r9pfrgdqspk-json-c-0.19/lib --extra-include-dirs=/nix/store/ddz30mdds8zmci07gpdgbd7lb18n9wni-popt-1.19-dev/include --extra-lib-dirs=/nix/store/ddz30mdds8zmci07gpdgbd7lb18n9wni-popt-1.19-dev/lib --extra-lib-dirs=/nix/store/v6pydhs19nypcdi5152lrk29fd7p6cba-popt-1.19/lib --extra-include-dirs=/nix/store/jvr4xqhc8g9k0ppkkdwvq9n4cf6nma09-libargon2-20190702-dev/include --extra-lib-dirs=/nix/store/jvr4xqhc8g9k0ppkkdwvq9n4cf6nma09-libargon2-20190702-dev/lib --extra-lib-dirs=/nix/store/7cqqrhrgzcnas83apjz9pkk5xnjb3nbw-libargon2-20190702/lib --extra-lib-dirs=/nix/store/i7vd9zr0xs4y21nwd74njyy4vkmhw4h3-cryptsetup-2.8.8/lib --extra-lib-dirs=/nix/store/070ccxd0d80z66md9v6fdnp20yr4cdv2-kexec-tools-2.0.32/lib --extra-include-dirs=/nix/store/klqjs9ddcfsjm19zldh7vwf1dafa6p30-kmod-31-dev/include --extra-lib-dirs=/nix/store/klqjs9ddcfsjm19zldh7vwf1dafa6p30-kmod-31-dev/lib --extra-lib-dirs=/nix/store/4p6y62hn41i8cc5xj5fmw75csl3ax6zb-kmod-31-lib/lib --extra-include-dirs=/nix/store/ri6s6yvg64q5f82vjy6hdcn4dqa77pij-libseccomp-2.6.1-dev/include --extra-lib-dirs=/nix/store/ri6s6yvg64q5f82vjy6hdcn4dqa77pij-libseccomp-2.6.1-dev/lib --extra-lib-dirs=/nix/store/7yykicz2bw6ykhnkq6mdb5nikvaasqdx-libseccomp-2.6.1-lib/lib --extra-include-dirs=/nix/store/6bx94kba7kj125jmbr5y5rnq87jg3ld3-linux-pam-1.7.2/include --extra-lib-dirs=/nix/store/6bx94kba7kj125jmbr5y5rnq87jg3ld3-linux-pam-1.7.2/lib --extra-include-dirs=/nix/store/bc2g72fgs7hy8ksvfayp7x040qyfsbjh-pcre2-10.49-dev/include --extra-lib-dirs=/nix/store/bc2g72fgs7hy8ksvfayp7x040qyfsbjh-pcre2-10.49-dev/lib --extra-lib-dirs=/nix/store/0xv35fl53r5j8l99wcxqy417bx98ldn1-pcre2-10.49/lib --extra-include-dirs=/nix/store/cnj2b9w1mmqgwqk0d5ydy6ycgicxgc7r-libmicrohttpd-1.0.10-dev/include --extra-lib-dirs=/nix/store/cnj2b9w1mmqgwqk0d5ydy6ycgicxgc7r-libmicrohttpd-1.0.10-dev/lib --extra-lib-dirs=/nix/store/q9xsg297cbwk6bjp3r4qdj1wzkcrc4rr-libmicrohttpd-1.0.10/lib --extra-include-dirs=/nix/store/v0za5igd1aqm9iv4aq1mf9mh8lpi4fmd-gnutls-3.8.13-dev/include --extra-lib-dirs=/nix/store/v0za5igd1aqm9iv4aq1mf9mh8lpi4fmd-gnutls-3.8.13-dev/lib --extra-include-dirs=/nix/store/jr542a3r5cm611xy7srs4m4qpgglci7c-nettle-3.10.2-dev/include --extra-lib-dirs=/nix/store/jr542a3r5cm611xy7srs4m4qpgglci7c-nettle-3.10.2-dev/lib --extra-lib-dirs=/nix/store/viy2adzkvh5hpq6c7hidrqf6ky8701hg-nettle-3.10.2/lib --extra-lib-dirs=/nix/store/hga3z24jkdrp5dlcykaxb8a73mc01579-gnutls-3.8.13/lib --extra-include-dirs=/nix/store/w78d0y2yn4xff8jqsg6p3513f7z4sv4s-p11-kit-0.26.5-dev/include --extra-lib-dirs=/nix/store/w78d0y2yn4xff8jqsg6p3513f7z4sv4s-p11-kit-0.26.5-dev/lib --extra-lib-dirs=/nix/store/irwzp1lvnhxg0cwjf8s0f21i4y6r0ryg-p11-kit-0.26.5/lib --extra-include-dirs=/nix/store/rhc7yhp0yi6syfndp6x7zhsxzp998gr0-libfido2-1.17.0-dev/include --extra-lib-dirs=/nix/store/rhc7yhp0yi6syfndp6x7zhsxzp998gr0-libfido2-1.17.0-dev/lib --extra-lib-dirs=/nix/store/ys2z6akjkbq07yzzn105dx7jl4g5a1ps-libfido2-1.17.0/lib --extra-include-dirs=/nix/store/sf4prxxm6bjlnia1d4a5b37dzv3yc8lc-libbpf-1.8.0/include --extra-lib-dirs=/nix/store/sf4prxxm6bjlnia1d4a5b37dzv3yc8lc-libbpf-1.8.0/lib --extra-include-dirs=/nix/store/a5139imqfv1b26w56407qggwpa8hqdr1-tpm2-tss-4.2.2-dev/include --extra-lib-dirs=/nix/store/a5139imqfv1b26w56407qggwpa8hqdr1-tpm2-tss-4.2.2-dev/lib --extra-lib-dirs=/nix/store/q8frzcg5w67jsjzi2iph1i2pj47v16dm-tpm2-tss-4.2.2/lib --extra-include-dirs=/nix/store/bc8vc0y3c4bh9zdk71kn13zy44x1gvci-libpwquality-1.4.5-dev/include --extra-lib-dirs=/nix/store/bc8vc0y3c4bh9zdk71kn13zy44x1gvci-libpwquality-1.4.5-dev/lib --extra-lib-dirs=/nix/store/d6s4m72dlf3px7nk9mgfkbak7gzkp7yb-libpwquality-1.4.5-lib/lib --extra-include-dirs=/nix/store/fz3x7r8ilb9vpsva43zgn023v41r16my-qrencode-4.1.1-dev/include --extra-lib-dirs=/nix/store/fz3x7r8ilb9vpsva43zgn023v41r16my-qrencode-4.1.1-dev/lib --extra-lib-dirs=/nix/store/j6d2f1n0jg17qana5x5j2aagijdzpl6y-qrencode-4.1.1/lib --extra-include-dirs=/nix/store/l2lwim9vqbbysq83j4izvpyh8p2nxd9c-libarchive-3.8.10-dev/include --extra-lib-dirs=/nix/store/l2lwim9vqbbysq83j4izvpyh8p2nxd9c-libarchive-3.8.10-dev/lib --extra-include-dirs=/nix/store/p630l6bcawk8f6cizj1rfx40gzli3lbl-attr-2.6.0-dev/include --extra-lib-dirs=/nix/store/p630l6bcawk8f6cizj1rfx40gzli3lbl-attr-2.6.0-dev/lib --extra-lib-dirs=/nix/store/mr8ndhvq9rgvrvhm4jl7wkfnfi9270f3-attr-2.6.0/lib --extra-lib-dirs=/nix/store/9ia6kxman3d1067zpwv6ldninxghvz9a-libarchive-3.8.10-lib/lib --extra-lib-dirs=/nix/store/00mpgdrlblwr5jd0w7c4gn00gpkfzdsh-xkeyboard-config-2.49/lib --extra-include-dirs=/nix/store/54rpj51py2gzk4wj220zqain9d2y0qi7-libxml2-2.15.4-dev/include --extra-lib-dirs=/nix/store/54rpj51py2gzk4wj220zqain9d2y0qi7-libxml2-2.15.4-dev/lib --extra-lib-dirs=/nix/store/4janjqhfvx8iizaclqgjkj147561sn17-libxml2-2.15.4/lib --extra-include-dirs=/nix/store/bpiag5fh1wg3jj20haymv5cpfrnw57ab-sqlite-3.54.0-dev/include --extra-lib-dirs=/nix/store/bpiag5fh1wg3jj20haymv5cpfrnw57ab-sqlite-3.54.0-dev/lib --extra-lib-dirs=/nix/store/ylydwkhiq08ipqmw3xwdd6zivd9vbr7p-sqlite-3.54.0/lib --extra-include-dirs=/nix/store/3d6ya4ljyzvq4wf8749drxg296wgppj8-icu4c-78.3-dev/include --extra-lib-dirs=/nix/store/3d6ya4ljyzvq4wf8749drxg296wgppj8-icu4c-78.3-dev/lib --extra-lib-dirs=/nix/store/g31rp8s4vw29dc1fcy7immbg6cz5h1i6-icu4c-78.3/lib --extra-include-dirs=/nix/store/iqsfgdnn02nr0fi75ndpc1410gs82n5p-libsoup-3.8.1-dev/include --extra-lib-dirs=/nix/store/iqsfgdnn02nr0fi75ndpc1410gs82n5p-libsoup-3.8.1-dev/lib --extra-lib-dirs=/nix/store/0ajxhnzhb1hw74m222pxkvrq1i2rdfq1-libsoup-3.8.1/lib --extra-include-dirs=/nix/store/wfph90p2fsgsjpfdh7cmrj8n0xks5izy-json-glib-1.10.8-dev/include --extra-lib-dirs=/nix/store/wfph90p2fsgsjpfdh7cmrj8n0xks5izy-json-glib-1.10.8-dev/lib --extra-lib-dirs=/nix/store/s6cjdgx7gs0zfrab7k2d5h2bhiq1p808-json-glib-1.10.8/lib --extra-include-dirs=/nix/store/q3g0zckb536xbrnd77h6h4zzirpsw7nk-avahi-0.8-dev/include --extra-lib-dirs=/nix/store/q3g0zckb536xbrnd77h6h4zzirpsw7nk-avahi-0.8-dev/lib --extra-lib-dirs=/nix/store/8am85rkw3qpzbqjvr3bwhixq3fpa0acn-avahi-0.8/lib --extra-include-dirs=/nix/store/rk8vj9vg3a28chhcak7a22vswi7slx38-libstemmer-3.1.1/include --extra-lib-dirs=/nix/store/rk8vj9vg3a28chhcak7a22vswi7slx38-libstemmer-3.1.1/lib --extra-include-dirs=/nix/store/dhcb30fkbfxh60b971x74g89gvpp3q9h-libxtst-1.2.6/include --extra-lib-dirs=/nix/store/dhcb30fkbfxh60b971x74g89gvpp3q9h-libxtst-1.2.6/lib --extra-include-dirs=/nix/store/6kbrsk17rg58gkjwhxwi902m1jgg94kz-systemd-minimal-libs-262.2-dev/include --extra-lib-dirs=/nix/store/6kbrsk17rg58gkjwhxwi902m1jgg94kz-systemd-minimal-libs-262.2-dev/lib --extra-lib-dirs=/nix/store/zcaw1i3b7xqkg5pxl26q2pk50vkxsyc1-systemd-minimal-libs-262.2/lib --extra-include-dirs=/nix/store/212qlh9y53w1b86x2rwfnqqzirp4bbz4-lzo-2.10-dev/include --extra-lib-dirs=/nix/store/212qlh9y53w1b86x2rwfnqqzirp4bbz4-lzo-2.10-dev/lib --extra-lib-dirs=/nix/store/drnd9haqp9npj3nwl66q9ijicxiq22b6-lzo-2.10/lib --extra-include-dirs=/nix/store/ssxbwqazcy5y0s2n6b8v2qb2d45acpp9-libsysprof-capture-51.0/include --extra-lib-dirs=/nix/store/ssxbwqazcy5y0s2n6b8v2qb2d45acpp9-libsysprof-capture-51.0/lib --extra-include-dirs=/nix/store/dk873bddl1gkgzsxbaplql33j4fxqrgz-bash-interactive-5.3p20-dev/include --extra-lib-dirs=/nix/store/dk873bddl1gkgzsxbaplql33j4fxqrgz-bash-interactive-5.3p20-dev/lib --extra-lib-dirs=/nix/store/f2vx9dwv62pmwpz26nsv94kq5jb7b3gp-bash-interactive-5.3p20/lib --extra-include-dirs=/nix/store/ckkdsnjxj0ikyvyip6zp6y21jiw7vfb7-libsystemtap-5.5/include --extra-include-dirs=/nix/store/90j2wfqgnvqdn53yki9q8i9kb5rzp1vc-libselinux-3.11-dev/include --extra-lib-dirs=/nix/store/90j2wfqgnvqdn53yki9q8i9kb5rzp1vc-libselinux-3.11-dev/lib --extra-lib-dirs=/nix/store/g0nc17mdbd26l3dm2rinpic43jjq1dc1-libselinux-3.11/lib --extra-include-dirs=/nix/store/7flg38ddhgaqvs7m3rgcijr1b6ayfmp7-xtrans-1.6.0/include --extra-include-dirs=/nix/store/jfwbqj4yf601lmcfhcws2zvia1w9fnmp-libthai-0.1.30-dev/include --extra-lib-dirs=/nix/store/jfwbqj4yf601lmcfhcws2zvia1w9fnmp-libthai-0.1.30-dev/lib --extra-lib-dirs=/nix/store/kmwv6fjmfj0q1wmjbqwpg1hq7anbpddb-libthai-0.1.30/lib --extra-include-dirs=/nix/store/k4nzzrajrmww65lxxjj79mvdrdl7cqwj-libusb-1.0.30-dev/include --extra-lib-dirs=/nix/store/k4nzzrajrmww65lxxjj79mvdrdl7cqwj-libusb-1.0.30-dev/lib --extra-lib-dirs=/nix/store/gf14zsrxldhycr8248wznap8rjrl79xi-libusb-1.0.30/lib --extra-include-dirs=/nix/store/yh04z84kh9mbdnmy90sqq3wpklw869cf-libpaper-2.2.8/include --extra-lib-dirs=/nix/store/yh04z84kh9mbdnmy90sqq3wpklw869cf-libpaper-2.2.8/lib --extra-include-dirs=/nix/store/y0w70a7hlichp56fi87ndh5fq7gdkwz5-libcap-ng-0.9.6-dev/include --extra-lib-dirs=/nix/store/y0w70a7hlichp56fi87ndh5fq7gdkwz5-libcap-ng-0.9.6-dev/lib --extra-lib-dirs=/nix/store/7m9w9ky019p9sbcbxjgygnx3n8rif52q-libcap-ng-0.9.6/lib --extra-lib-dirs=/nix/store/kp7svjb47i1227zs2w1zwpj8lrwcrxir-perl-5.42.3/lib --extra-include-dirs=/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/include --extra-lib-dirs=/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib --extra-include-dirs=/nix/store/hz06fig5yzzy7pz2a1m549x9dfd63snk-dejagnu-1.6.3/include --extra-include-dirs=/nix/store/jwwiyn4p7lzpsj536x9j6jf27h7gpjhj-bash-5.3p20-dev/include --extra-lib-dirs=/nix/store/jwwiyn4p7lzpsj536x9j6jf27h7gpjhj-bash-5.3p20-dev/lib --extra-lib-dirs=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/lib --extra-lib-dirs=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/lib --extra-include-dirs=/nix/store/w395z84402hj08l08i9d5y9sxahjvdg5-db-4.8.30-dev/include --extra-lib-dirs=/nix/store/10nl9ih4hxg0kczidsx5z9j0kjw4gzgl-db-4.8.30/lib --extra-include-dirs=/nix/store/c53rd85nhp20kdajb5lj7bvlnwrlc6xy-libtasn1-4.21.0-dev/include --extra-lib-dirs=/nix/store/c53rd85nhp20kdajb5lj7bvlnwrlc6xy-libtasn1-4.21.0-dev/lib --extra-lib-dirs=/nix/store/r7yh6045y8ic1jfdvcpvj869bqv3q9ny-libtasn1-4.21.0/lib --extra-include-dirs=/nix/store/abycx0cw5nqjna6wxh12c85ml8jczy0z-libunistring-1.4.2-dev/include --extra-lib-dirs=/nix/store/f2i0dpmh1pbk1mbjn4kbp1ddixm946ma-libunistring-1.4.2/lib --extra-include-dirs=/nix/store/qx2kdvb2g501mj4miwra2nb5sbgxl8rv-unbound-1.26.2/include --extra-lib-dirs=/nix/store/qx2kdvb2g501mj4miwra2nb5sbgxl8rv-unbound-1.26.2/lib --extra-lib-dirs=/nix/store/1pmvi30ahrr71x2m1ix8gbsw6l4y57g6-unbound-1.26.2-lib/lib --extra-include-dirs=/nix/store/3yvksylaz27iyrw4prdmdg159mfs18in-libcbor-0.14.1-dev/include --extra-lib-dirs=/nix/store/3yvksylaz27iyrw4prdmdg159mfs18in-libcbor-0.14.1-dev/lib --extra-lib-dirs=/nix/store/gp14223avm3fd25zgid3fz9pgv6bzd08-libcbor-0.14.1/lib --extra-include-dirs=/nix/store/hlh0nd134i03vcm8hm0a489s36sl8gxh-pcsclite-2.5.3-dev/include --extra-lib-dirs=/nix/store/hlh0nd134i03vcm8hm0a489s36sl8gxh-pcsclite-2.5.3-dev/lib --extra-lib-dirs=/nix/store/6c0bllhzq9ir08cq527vcf7jdrlffwp1-pcsclite-2.5.3-lib/lib --extra-lib-dirs=/nix/store/iryg0gw5qmnqdwc537asqkvdhkjg44ss-pcsclite-2.5.3/lib --extra-include-dirs=/nix/store/2x4lf3gvk0i0hy2rrqk8h9s95hdvcbc5-uthash-2.4.0/include --extra-include-dirs=/nix/store/l5ym06q6jcrp271jiwripvc0kwv4pymf-libtpms-0.10.2-unstable-2026-05-06-dev/include --extra-lib-dirs=/nix/store/l5ym06q6jcrp271jiwripvc0kwv4pymf-libtpms-0.10.2-unstable-2026-05-06-dev/lib --extra-lib-dirs=/nix/store/ly0qcpf7lg0nv28ydrijq070kn7idzsv-libtpms-0.10.2-unstable-2026-05-06/lib --extra-include-dirs=/nix/store/lph38c6syakq4anbqlw2x62maplkbx2h-cmocka-2.0.2/include --extra-lib-dirs=/nix/store/lph38c6syakq4anbqlw2x62maplkbx2h-cmocka-2.0.2/lib --extra-include-dirs=/nix/store/004iy9db2wqay1i2hw2lf503f25z5rdg-cracklib-2.10.4-dev/include --extra-lib-dirs=/nix/store/ncj0gh34nagbkv1kp1fmj2fnpnpcsdnq-cracklib-2.10.4/lib --extra-lib-dirs=/nix/store/dwkdk253fxdrkd8323zf14jy9l12kcg7-libpthread-stubs-0.5/lib --extra-include-dirs=/nix/store/v93dym5dmn88sapwjqw9s94fp3f30akw-libxdmcp-1.1.5-dev/include --extra-lib-dirs=/nix/store/v93dym5dmn88sapwjqw9s94fp3f30akw-libxdmcp-1.1.5-dev/lib --extra-lib-dirs=/nix/store/fndx5q2c3745k3mv7spgakzsih55q5jr-libxdmcp-1.1.5/lib --extra-lib-dirs=/nix/store/vc4l9rkgslav938rv9dbv7w89vxhpwc6-xcb-proto-1.17.0/lib --extra-include-dirs=/nix/store/w3ina8nc74ij1kkvi4fnldphap209knk-libdaemon-0.14-dev/include --extra-lib-dirs=/nix/store/w3ina8nc74ij1kkvi4fnldphap209knk-libdaemon-0.14-dev/lib --extra-lib-dirs=/nix/store/akfl98wizl3n1k97p22mdv38ffmapx80-libdaemon-0.14/lib --extra-include-dirs=/nix/store/ip4iypx6i14c2hrp8di6fdcsyvljgfaf-libevent-2.1.13-dev/include --extra-lib-dirs=/nix/store/ip4iypx6i14c2hrp8di6fdcsyvljgfaf-libevent-2.1.13-dev/lib --extra-lib-dirs=/nix/store/fcxzypsw2d71z6m9l7ajnfn6737c47pf-libevent-2.1.13/lib --extra-lib-dirs=/nix/store/j40r7p5gn5n3mgpds7665d160xzfd422-libevent-2.1.13-openssl/lib --extra-include-dirs=/nix/store/bd063bj4v68m1c3g3ancasx5hf3dgr1h-systemd-minimal-262.2-dev/include --extra-lib-dirs=/nix/store/bd063bj4v68m1c3g3ancasx5hf3dgr1h-systemd-minimal-262.2-dev/lib --extra-lib-dirs=/nix/store/7s49mw0qbpzr566a8msbffi40fh8w5qc-systemd-minimal-262.2/lib --extra-include-dirs=/nix/store/yzy9hybv5b11iwplg08v5pd1sbjv8rw6-readline-8.3p3-dev/include --extra-lib-dirs=/nix/store/yzy9hybv5b11iwplg08v5pd1sbjv8rw6-readline-8.3p3-dev/lib --extra-include-dirs=/nix/store/8prqv882m66g26wkmp5fdxkg3wyrsdp6-ncurses-6.6-dev/include --extra-lib-dirs=/nix/store/8prqv882m66g26wkmp5fdxkg3wyrsdp6-ncurses-6.6-dev/lib --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/w3mc9w78pkmd9ik2jz72i6yprwwdfnwq-readline-8.3p3/lib --extra-include-dirs=/nix/store/lwnibrr052kcagn1p1b4rndzcgrf1ikx-libsepol-3.11-dev/include --extra-lib-dirs=/nix/store/lwnibrr052kcagn1p1b4rndzcgrf1ikx-libsepol-3.11-dev/lib --extra-lib-dirs=/nix/store/6hiphc9f5km8pagn530yxv0qqvfxw8sw-libsepol-3.11/lib --extra-include-dirs=/nix/store/dg347ickrw5a471q0pj4adkivmmvfzbc-libdatrie-2019-12-20-dev/include --extra-lib-dirs=/nix/store/dg347ickrw5a471q0pj4adkivmmvfzbc-libdatrie-2019-12-20-dev/lib --extra-lib-dirs=/nix/store/mf9nlm804rmj4hsl7iwwl80wpk48wsvv-libdatrie-2019-12-20-lib/lib --extra-include-dirs=/nix/store/x492fcwrp2skgp11r1awaxwmp0pai4jz-mpdecimal-4.0.1-dev/include --extra-lib-dirs=/nix/store/x492fcwrp2skgp11r1awaxwmp0pai4jz-mpdecimal-4.0.1-dev/lib --extra-lib-dirs=/nix/store/mgqxc9afwl9hnxhx86qlw28f9rrh8kvi-mpdecimal-4.0.1-cxx/lib --extra-lib-dirs=/nix/store/jd9lwqnwqvmvpi6cc39j5ybiyx6mypgy-mpdecimal-4.0.1/lib --extra-include-dirs=/nix/store/a7kz600f75n5ddsfqp1ariqgwkhffkh1-bluez-headers-5.87/include --extra-include-dirs=/nix/store/fsvla7imvaj22lpxbsy3k3dgyis29f6n-tzdata-2026f-dev/include --extra-lib-dirs=/nix/store/fsvla7imvaj22lpxbsy3k3dgyis29f6n-tzdata-2026f-dev/lib --extra-include-dirs=/nix/store/bfz6kn93yc5rmw9pnzyi83lxx8jzr3hq-gdbm-1.26-dev/include --extra-lib-dirs=/nix/store/qrlwz32dgjy6dxx2qjh6c0rnvnznr3mw-gdbm-1.26-lib/lib --extra-include-dirs=/nix/store/qnwnjf4bmbmwksa88hnqiafqi5sqnxp3-expect-5.45.4-dev/include --extra-include-dirs=/nix/store/2pp4p392iwkl3aqn11mkp19924giiw41-tcl-8.6.16/include --extra-lib-dirs=/nix/store/2pp4p392iwkl3aqn11mkp19924giiw41-tcl-8.6.16/lib --extra-lib-dirs=/nix/store/vx31knn2jf6n4dylvs6x9k7kcnpa0kxc-expect-5.45.4/lib --extra-include-dirs=/nix/store/nlja1jx1y2w72g3d35frgr2zzdy1pi9b-keyutils-1.6.3-dev/include --extra-lib-dirs=/nix/store/nlja1jx1y2w72g3d35frgr2zzdy1pi9b-keyutils-1.6.3-dev/lib --extra-lib-dirs=/nix/store/z6j4j9x26mjfkwv4hfzvzp3k4xvaisj4-keyutils-1.6.3-lib/lib --extra-include-dirs=/nix/store/bi828s9sjqprpyhivljd23rna2b38bs7-libedit-20260508-3.1-dev/include --extra-lib-dirs=/nix/store/bi828s9sjqprpyhivljd23rna2b38bs7-libedit-20260508-3.1-dev/lib --extra-lib-dirs=/nix/store/sp4vx72kdbsnk48h9rpvlfvdh5mcz1nh-libedit-20260508-3.1/lib --extra-include-dirs=/nix/store/16pd38r79ib7pdpdmga8c4x4zzhr8vj2-c-ares-1.34.9-dev/include --extra-lib-dirs=/nix/store/16pd38r79ib7pdpdmga8c4x4zzhr8vj2-c-ares-1.34.9-dev/lib --extra-lib-dirs=/nix/store/545nk36m9fkfjr06glsx38prgnza5zjv-c-ares-1.34.9/lib --extra-include-dirs=/nix/store/3w9v5ckprq0mdvr65mj8vkn6qryiank0-libev-4.33/include --extra-lib-dirs=/nix/store/3w9v5ckprq0mdvr65mj8vkn6qryiank0-libev-4.33/lib --extra-include-dirs=/nix/store/i38glk35wdsk5g8wij1rcm9l90sv7q21-libaio-0.3.113/include --extra-lib-dirs=/nix/store/i38glk35wdsk5g8wij1rcm9l90sv7q21-libaio-0.3.113/lib --extra-include-dirs=/nix/store/pk1w1qhyqijjrqnfdmxdzg1iqkclipvf-libxslt-1.1.45-dev/include --extra-lib-dirs=/nix/store/pk1w1qhyqijjrqnfdmxdzg1iqkclipvf-libxslt-1.1.45-dev/lib --extra-lib-dirs=/nix/store/m1ysya3r6ciy5y8iw1q8k54y8ps6mrj6-libxslt-1.1.45/lib --extra-lib-dirs=/nix/store/qf39wk0iancabc77x987m3v7rfb11czk-python3.14-pygments-2.21.0/lib --extra-lib-dirs=/nix/store/pvsr6d0saldqjqln873icl5dlab3m4q9-python3.14-lxml-6.1.3/lib --extra-include-dirs=/nix/store/ab3y0zcjzjyih5qr4ms2qm4h43af7j3j-giflib-6.1.3/include --extra-lib-dirs=/nix/store/ab3y0zcjzjyih5qr4ms2qm4h43af7j3j-giflib-6.1.3/lib --extra-lib-dirs=/nix/store/y0y49nqm4h69sb0bai357bpi60268ym1-xorg-server-21.1.25/lib --extra-lib-dirs=/nix/store/9j9wh6i03gf80022pv0s77naw5hj6agb-xterm-412/lib --extra-include-dirs=/nix/store/1yabslhcz7ixp8dyb2wlsj159dcl8wrz-gobject-introspection-wrapped-1.86.0-dev/include --extra-lib-dirs=/nix/store/1yabslhcz7ixp8dyb2wlsj159dcl8wrz-gobject-introspection-wrapped-1.86.0-dev/lib --extra-lib-dirs=/nix/store/cqkm0i4lxg2zyc7l3fqjmqc3hq04v0bq-gobject-introspection-wrapped-1.86.0/lib
Using Parsec parser
Configuring taffybar-7.1.0...
Flags chosen: deprecated-pager-hints=True
Error: [Cabal-1008]
The program &#x27;hspec-discover&#x27; version &gt;=2 &amp;&amp; &lt;3 is required but the version of /nix/store/6ivhmvapr6y926907h08gpq56fvl3fyy-hspec-discover-2.11.17/bin/hspec-discover could not be determined.
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:2276:21 in Cabal-3.14.2.0-bb32:Distribution.Simple.Configure
</pre>

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 837 warnings in 283.79s (0:04:43) =</pre>
