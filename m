From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemtap-unwrapped: fix 32bit build
Date: Thu, 15 Jan 2026 08:46:10 +0000
Message-ID: <480200.c3753590895@nixpkgs.nixlore.dev>
In-Reply-To: <480200@nixpkgs.nixlore.dev>
References: <480200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480200#issuecomment-3753590895
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480200`
Commit: `923431a2e8bf63af43515adcb1e6b4285546bf4f`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- exactaudiocopy
- parallel-launcher
- taisei
- vessel
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 406 packages built:

- androidenv.androidPkgs.tools
- androidenv.test-suite
- ankama-launcher
- arma3-unix-launcher
- atlauncher
- azahar
- bottles
- bottles-unwrapped
- brgenml1cupswrapper
- brgenml1lpr
- bs-manager
- cemu
- cnijfilter_2_80
- cups-brother-hl1110
- cups-brother-hl1210w
- cups-brother-hl2260d
- cups-brother-hl3140cw
- cups-brother-hll2340dw
- dcp375cwlpr
- dcp9020cdwlpr
- driversi686Linux.intel-media-driver
- driversi686Linux.intel-media-driver.dev
- driversi686Linux.intel-vaapi-driver
- driversi686Linux.libva-vdpau-driver
- driversi686Linux.libvdpau-va-gl
- mesa_i686 (driversi686Linux.mesa)
- driversi686Linux.mesa-demos
- mesa_i686.cross_tools (driversi686Linux.mesa.cross_tools)
- mesa_i686.debug (driversi686Linux.mesa.debug)
- mesa_i686.opencl (driversi686Linux.mesa.opencl)
- mesa_i686.spirv2dxil (driversi686Linux.mesa.spirv2dxil)
- faugus-launcher
- game-rs
- gamemode
- gamemode.dev
- gamemode.lib
- gamemode.man
- goverlay
- goverlay.man
- gwe
- heroic
- heroic-unwrapped
- immersed
- itch
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.steam-launcher
- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-supafaust
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.blastem
- libretro.bluemsx
- libretro.bsnes
- libretro.bsnes-hd
- libretro.bsnes-mercury
- libretro.bsnes-mercury-balanced
- libretro.bsnes-mercury-performance
- libretro.citra
- libretro.desmume
- libretro.desmume2015
- libretro.dolphin
- libretro.dosbox
- libretro.dosbox-pure
- libretro.easyrpg
- libretro.eightyone
- libretro.fbalpha2012
- libretro.fbneo
- libretro.fceumm
- libretro.flycast
- libretro.fmsx
- libretro.freeintv
- libretro.fuse
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.melonds
- libretro.mesen
- libretro.mesen-s
- libretro.meteor
- libretro.mgba
- libretro.mrboom
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.nxengine
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx-rearmed (libretro.pcsx_rearmed)
- libretro.pcsx2
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.prboom
- libretro.prosystem
- libretro.puae
- libretro.quicknes
- libretro.same_cdi
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2005-plus
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.swanstation
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.tic80
- libretro.twenty-fortyeight
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.vice-x128
- libretro.vice-x64
- libretro.vice-x64dtv
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.virtualjaguar
- libretro.yabause
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta (linuxKernel.packages.linux_5_10.nvidia_x11_latest)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin (linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta (linuxKernel.packages.linux_5_15.nvidia_x11_latest)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin (linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta (linuxKernel.packages.linux_6_1.nvidia_x11_latest)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11.lib32, linuxPackages.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11_beta (linuxKernel.packages.linux_6_12.nvidia_x11_beta, linuxPackages.nvidia_x11_latest)
- linuxPackages.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_12.nvidia_x11_beta.bin, linuxPackages.nvidia_x11_latest.bin)
- linuxPackages.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_beta.firmware, linuxPackages.nvidia_x11_latest.firmware)
- linuxPackages.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_beta.lib32, linuxPackages.nvidia_x11_latest.lib32)
- linuxPackages.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12.nvidia_x11_legacy535)
- linuxPackages.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.bin)
- linuxPackages.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.firmware)
- linuxPackages.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.lib32)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin)
- linuxPackages.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware)
- linuxPackages.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11, linuxKernel.packages.linux_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin, linuxKernel.packages.linux_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta, linuxKernel.packages.linux_hardened.nvidia_x11_latest)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.bin, linuxKernel.packages.linux_hardened.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_18.nvidia_x11, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_18.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_18.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_18.nvidia_x11.lib32, linuxPackages_latest.nvidia_x11_production.lib32)
- linuxPackages_latest.nvidia_x11_beta (linuxKernel.packages.linux_6_18.nvidia_x11_beta, linuxPackages_latest.nvidia_x11_latest)
- linuxPackages_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_18.nvidia_x11_beta.bin, linuxPackages_latest.nvidia_x11_latest.bin)
- linuxPackages_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_18.nvidia_x11_beta.firmware, linuxPackages_latest.nvidia_x11_latest.firmware)
- linuxPackages_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_18.nvidia_x11_beta.lib32, linuxPackages_latest.nvidia_x11_latest.lib32)
- linuxPackages_latest.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_18.nvidia_x11_legacy535)
- linuxPackages_latest.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.bin)
- linuxPackages_latest.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.firmware)
- linuxPackages_latest.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.lib32)
- linuxPackages_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta)
- linuxPackages_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.bin)
- linuxPackages_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta (linuxKernel.packages.linux_6_6.nvidia_x11_latest)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11, linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin, linuxPackages_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware, linuxPackages_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32, linuxPackages_lqx.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11_beta (linuxKernel.packages.linux_lqx.nvidia_x11_beta, linuxPackages_lqx.nvidia_x11_latest)
- linuxPackages_lqx.nvidia_x11_beta.bin (linuxKernel.packages.linux_lqx.nvidia_x11_beta.bin, linuxPackages_lqx.nvidia_x11_latest.bin)
- linuxPackages_lqx.nvidia_x11_beta.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_beta.firmware, linuxPackages_lqx.nvidia_x11_latest.firmware)
- linuxPackages_lqx.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_beta.lib32, linuxPackages_lqx.nvidia_x11_latest.lib32)
- linuxPackages_lqx.nvidia_x11_legacy535 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535)
- linuxPackages_lqx.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.bin)
- linuxPackages_lqx.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.firmware)
- linuxPackages_lqx.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.lib32)
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin, linuxPackages_xanmod.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware, linuxPackages_xanmod.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32, linuxPackages_xanmod.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta, linuxPackages_xanmod.nvidia_x11_latest)
- linuxPackages_xanmod.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin, linuxPackages_xanmod.nvidia_x11_latest.bin)
- linuxPackages_xanmod.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware, linuxPackages_xanmod.nvidia_x11_latest.firmware)
- linuxPackages_xanmod.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32, linuxPackages_xanmod.nvidia_x11_latest.lib32)
- linuxPackages_xanmod.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535)
- linuxPackages_xanmod.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.bin)
- linuxPackages_xanmod.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.firmware)
- linuxPackages_xanmod.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.lib32)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin, linuxPackages_xanmod_latest.nvidia_x11_production.bin, linuxPackages_xanmod_stable.nvidia_x11.bin, linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware, linuxPackages_xanmod_latest.nvidia_x11_production.firmware, linuxPackages_xanmod_stable.nvidia_x11.firmware, linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32, linuxPackages_xanmod_latest.nvidia_x11_production.lib32, linuxPackages_xanmod_stable.nvidia_x11.lib32, linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta, linuxPackages_xanmod_latest.nvidia_x11_latest, linuxPackages_xanmod_stable.nvidia_x11_beta, linuxPackages_xanmod_stable.nvidia_x11_latest)
- linuxPackages_xanmod_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin, linuxPackages_xanmod_latest.nvidia_x11_latest.bin, linuxPackages_xanmod_stable.nvidia_x11_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_latest.bin)
- linuxPackages_xanmod_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware, linuxPackages_xanmod_latest.nvidia_x11_latest.firmware, linuxPackages_xanmod_stable.nvidia_x11_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_latest.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32, linuxPackages_xanmod_latest.nvidia_x11_latest.lib32, linuxPackages_xanmod_stable.nvidia_x11_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_latest.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535, linuxPackages_xanmod_stable.nvidia_x11_legacy535)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.bin, linuxPackages_xanmod_stable.nvidia_x11_legacy535.bin)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.firmware, linuxPackages_xanmod_stable.nvidia_x11_legacy535.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.lib32, linuxPackages_xanmod_stable.nvidia_x11_legacy535.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta, linuxPackages_zen.nvidia_x11_latest)
- linuxPackages_zen.nvidia_x11_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_beta.bin, linuxPackages_zen.nvidia_x11_latest.bin)
- linuxPackages_zen.nvidia_x11_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware, linuxPackages_zen.nvidia_x11_latest.firmware)
- linuxPackages_zen.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32, linuxPackages_zen.nvidia_x11_latest.lib32)
- linuxPackages_zen.nvidia_x11_legacy535 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535)
- linuxPackages_zen.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin)
- linuxPackages_zen.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware)
- linuxPackages_zen.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxPackages_zen.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_zen.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- lutris
- lutris-free
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- mfcj470dw-cupswrapper
- mfcj470dwlpr
- mfcj6510dw-cupswrapper
- mfcj6510dwlpr
- mfcl2700dncupswrapper
- minigalaxy
- minigalaxy.dist
- nero-umu
- obs-studio-plugins.obs-vkcapture
- openloco
- opentrack
- pipelight
- playonlinux
- prismlauncher
- prismlauncher-unwrapped
- protontricks
- protontricks.dist
- q4wine
- quartus-prime-lite
- retroarch
- retroarch-bare
- retroarch-free
- retroarch-full
- rimsort
- slushload
- steam
- steam-run
- steam-run-free
- steam-tui
- steamcmd
- synthesia
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- umu-launcher
- unigine-sanctuary
- unigine-tropics
- virtualgl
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
- winePackages.base (winePackages.stable)
- winePackages.minimal
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- winePackages.wayland
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- wineWowPackages.wayland
- wineWowPackages.waylandFull
- wineWowPackages.yabridge
- wineasio
- xivlauncher
- yabridge
- yabridgectl
- zsnes
- zsnes2

---

Error logs: `x86_64-linux`

taisei
<pre>    with self._build_wrapper(code, env, extra_args, dependencies, mode, disable_cache=disable_cache) as p:
         ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/compilers.py&quot;, line 1328, in _build_wrapper
    args = self.build_wrapper_args(env, extra_args, dependencies, mode)
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/mixins/clike.py&quot;, line 405, in build_wrapper_args
    extra_args = mesonlib.listify([e(mode) if callable(e) else e for e in extra_args])
                                   ~^^^^^^
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/compiler.py&quot;, line 239, in _determine_args
    args += self.compiler.get_option_compile_args(None, self.interpreter.environment, self.subproject)
            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/cpp.py&quot;, line 501, in get_option_compile_args
    assert isinstance(rtti, bool)
           ~~~~~~~~~~^^^^^^^^^^^^
AssertionError

subprojects/basis_universal/meson.build:91:6: ERROR: Unhandled python exception

    This is a Meson bug and should be reported!</pre>

xpraWithNvenc
<pre>
/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---

Build failures seem unrelated:
- `exactaudiocopy` - fails on `cygwin` missing `src` (404 from url)
- `parallel-launcher` - fails on `libretro-parallel-n64-next`
- `taisei` - fails on meson error
- `vessel` - fails on missing `src` (as I do not own license for it)
- `xpraWithNvenc` - fails on something related to cuda kernels
