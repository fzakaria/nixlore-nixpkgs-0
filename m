From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Darwin "Broken" packages
Date: Thu, 29 Oct 2026 17:07:18 +0000
Message-ID: <580596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580596
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…that aren't really broken

These were marked broken some time in the past and never revisited. They build with `NIXPKGS_ALLOW_BROKEN=1` and `--option sandbox false`. Note: Some of these may have a broken dependency that needs to be marked as unbroken.

Remember to include `Tracking #580596` in your PR so we know which ones have been done.

P.S. Some of these may be fine on aarch64 but marked broken on x86_64.

- acme-dns #582342
- alcom
- apacheHttpdPackages.mod_python
- ~arrow-cpp~
- azurehound
- barrage
- batmon
- bettercap
- bic
- bigloo
- cdk-go
- chickenPackages_5.chickenEggs.glut
- chickenPackages_5.chickenEggs.opengl
- chickenPackages_5.chickenEggs.stty
- chrony
- ciftilib
- coan
- cod
- conceal
- coturn
- csound
- dapl
- dapl-native
- dnsmonster
- docuseal
- element
- enigma
- evebox
- fastnlo-toolkit
- fishPlugins.fzf
- fjo
- flex-ndax
- flitter
- freedroid
- freenukum
- gapcast
- geoclue2
- ghidra
- git-chain
- git-instafix
- gittyup
- go-mtpfs
- gotify-desktop
- grit
- gwyddion
- hof
- homebridge-config-ui-x
- http-scanner
- i3lock-color
- inav-blackbox-tools
- jfsw
- jp2a
- jsign
- jx
- kea
- klog-rs
- kokkos
- l8w8jwt
- lc0
- libaosd
- libfilezilla #580451
- libmpd
- livedl
- luaPackages.luxio
- lxqt.compton-conf
- lxqt.libdbusmenu-lxqt
- lxqt.qtermwidget
- magika-cli
- maigret
- minc_tools
- mlton20210117Binary
- mole
- monosat
- motion
- mruby
- mucommander
- muso
- mynewt-newtmgr
- navidrome
- nginxModules.zip
- nix-serve
- nncp
- npush
- ntpd-rs
- ocamlPackages.superbol-studio-oss
- octavePackages.strings
- oculante
- omorfi
- openrefine
- p2pool
- packr
- passes
- perlPackages.ImagePNGLibpng
- perlPackages.WWWMechanizeCGI
- pict-rs
- pithos
- pmars
- pomodoro
- powermanga
- python3Packages.hmmlearn
- python3Packages.kestra
- python3Packages.matplotlib-venn
- python3Packages.pyhanko
- python3Packages.pypass
- python3Packages.pysmbc
- python3Packages.simpful
- python3Packages.trytond
- ragelDev
- rsop
- rubyPackages.ovirt-engine-sdk
- rust-synapse-compress-state
- sanjuuni
- sbcl
- schleuder
- signal-backup-deduplicator
- slepc
- slimevr-server
- solanum
- speedcrunch
- stormlib
- supertuxkart
- swego
- swt
- tartan
- tclPackages.rl_json
- telepathy-mission-control
- tipidee
- unison
- uppy-companion
- vors
- vpv
- vsmartcard-pcsc-relay
- wahay
- x16.rom
- xnec2c
- xschem
- yaegi
- ytui-music
- zim
- zmap

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580596
