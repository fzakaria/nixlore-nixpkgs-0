From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.5.1 -> 0.5.2
Date: Sun, 18 Jan 2026 23:52:53 +0000
Message-ID: <477505.c3765895664@nixpkgs.nixlore.dev>
In-Reply-To: <477505@nixpkgs.nixlore.dev>
References: <477505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477505#issuecomment-3765895664
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477505`
Commit: `6df9ec335e2eb59abb9130adb7e805e9090275b3`

---
### `x86_64-linux`

  :fast_forward: 20 packages marked as broken and skipped:

- haskellPackages.hocker
- haskellPackages.hocker.data
- haskellPackages.hocker.doc
- haskellPackages.jenkinsPlugins2nix
- haskellPackages.jenkinsPlugins2nix.doc
- haskellPackages.nix-cache-server
- haskellPackages.nix-cache-server.doc
- haskellPackages.nix-freeze-tree
- haskellPackages.nix-tools
- haskellPackages.nix-tools.doc
- haskellPackages.nixfromnpm
- haskellPackages.nixfromnpm.data
- haskellPackages.nixfromnpm.doc
- haskellPackages.servant-nix
- haskellPackages.servant-nix.doc
- haskellPackages.yarn2nix
- haskellPackages.yarn2nix.doc
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng
- lixPackageSets.lix_2_93.nix-serve-ng

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- hydra
- hydra.doc
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 387 packages built:

- aba
- appvm
- attic-client
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin)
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
- catppuccin-sddm
- celeste
- chirpstack-concentratord
- colmena
- comma
- common-updater-scripts
- corto
- cosmic-applets
- cosmic-applibrary
- cosmic-bg
- cosmic-comp
- cosmic-comp.debug
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-store
- cosmic-term
- cosmic-workspaces-epoch
- cosmic-workspaces-epoch.debug
- crate2nix
- crush
- devenv
- dhall-nix
- dhall-nixpkgs
- disko
- dub-to-nix
- dydisnix
- engage
- engage.doc
- evil-helix
- examine
- find-billy
- forecast
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.dhall-nix
- haskellPackages.dhall-nix.doc
- haskellPackages.dhall-nixpkgs
- haskellPackages.dhall-nixpkgs.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.hnix
- haskellPackages.hnix.doc
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- helix
- helix.doc
- hercules-ci-agent
- home-manager
- just
- just.doc
- just.man
- kabeljau
- kcl
- libcosmicAppHook
- libnixxml
- lix (lixPackageSets.lix_2_93.lix)
- lix.debug (lixPackageSets.lix_2_93.lix.debug)
- lix.dev (lixPackageSets.lix_2_93.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_93.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_93.lix.doc)
- lix.man (lixPackageSets.lix_2_93.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.latest.colmena
- lixPackageSets.latest.lix
- lixPackageSets.latest.lix.debug
- lixPackageSets.latest.lix.dev
- lixPackageSets.latest.lix.devdoc
- lixPackageSets.latest.lix.doc
- lixPackageSets.latest.lix.man
- lixPackageSets.latest.nix-direnv
- lixPackageSets.latest.nix-eval-jobs
- lixPackageSets.latest.nix-fast-build
- lixPackageSets.latest.nix-fast-build.dist
- lixPackageSets.latest.nix-init
- lixPackageSets.latest.nix-update
- lixPackageSets.latest.nix-update.dist
- lixPackageSets.latest.nixpkgs-review
- lixPackageSets.latest.nixpkgs-review.dist
- lixPackageSets.latest.nixpkgs-reviewFull
- lixPackageSets.latest.nixpkgs-reviewFull.dist
- lixPackageSets.lix_2_93.colmena
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- lixPackageSets.lix_2_93.nix-init
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- lixPackageSets.lix_2_93.nixpkgs-review
- lixPackageSets.lix_2_93.nixpkgs-review.dist
- lixPackageSets.lix_2_93.nixpkgs-reviewFull
- lixPackageSets.lix_2_93.nixpkgs-reviewFull.dist
- localtunnel
- lua51Packages.luarocks-nix
- luarocks-nix (lua52Packages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdbook
- mdbook-cmdrun
- mdwatch
- meshlab
- mlv-app
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_31, nixVersions.stable)
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-du
- nix-forecast
- nix-index
- nix-init
- nix-pin
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve
- nix-serve-ng
- nix-template
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_31.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_31.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_31.man, nixVersions.stable.man)
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_33)
- nixVersions.latest.dev (nixVersions.nix_2_33.dev)
- nixVersions.latest.doc (nixVersions.nix_2_33.doc)
- nixVersions.latest.man (nixVersions.nix_2_33.man)
- nixVersions.nix_2_28
- nixVersions.nix_2_28.debug
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixVersions.nix_2_32
- nixVersions.nix_2_32.dev
- nixVersions.nix_2_32.doc
- nixVersions.nix_2_32.man
- nixci
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- nixseparatedebuginfod2
- nixtract
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- oboete
- omnix
- onagre
- pop-launcher
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.nix-kernel
- python314Packages.nix-kernel.dist
- python314Packages.nix-prefetch-github
- python314Packages.nix-prefetch-github.dist
- python314Packages.nix-prefetch-github.man
- python314Packages.pymeshlab
- quick-webapps
- ragenix
- rofi-games
- sbomnix
- sbomnix.dist
- ssh-openpgp-auth
- sshd-openpgp-auth
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- tasks
- terranix
- tests.devShellTools.nixos
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.lib-tests
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- turnon
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- xdg-desktop-portal-cosmic
- xdg-desktop-portal-cosmic.debug
- xosd-xft
- zon2nix

---
### `aarch64-linux`

  :fast_forward: 20 packages marked as broken and skipped:

- haskellPackages.hocker
- haskellPackages.hocker.data
- haskellPackages.hocker.doc
- haskellPackages.jenkinsPlugins2nix
- haskellPackages.jenkinsPlugins2nix.doc
- haskellPackages.nix-cache-server
- haskellPackages.nix-cache-server.doc
- haskellPackages.nix-freeze-tree
- haskellPackages.nix-tools
- haskellPackages.nix-tools.doc
- haskellPackages.nixfromnpm
- haskellPackages.nixfromnpm.data
- haskellPackages.nixfromnpm.doc
- haskellPackages.servant-nix
- haskellPackages.servant-nix.doc
- haskellPackages.yarn2nix
- haskellPackages.yarn2nix.doc
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng
- lixPackageSets.lix_2_93.nix-serve-ng

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- hydra
- hydra.doc
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 386 packages built:

- aba
- appvm
- attic-client
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin)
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
- catppuccin-sddm
- celeste
- chirpstack-concentratord
- colmena
- comma
- common-updater-scripts
- corto
- cosmic-applets
- cosmic-applibrary
- cosmic-bg
- cosmic-comp
- cosmic-comp.debug
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-store
- cosmic-term
- cosmic-workspaces-epoch
- cosmic-workspaces-epoch.debug
- crate2nix
- crush
- devenv
- dhall-nix
- dhall-nixpkgs
- disko
- dub-to-nix
- dydisnix
- engage
- engage.doc
- evil-helix
- examine
- find-billy
- forecast
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.dhall-nix
- haskellPackages.dhall-nix.doc
- haskellPackages.dhall-nixpkgs
- haskellPackages.dhall-nixpkgs.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.hnix
- haskellPackages.hnix.doc
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- helix
- helix.doc
- hercules-ci-agent
- home-manager
- just
- just.doc
- just.man
- kabeljau
- kcl
- libcosmicAppHook
- libnixxml
- lix (lixPackageSets.lix_2_93.lix)
- lix.debug (lixPackageSets.lix_2_93.lix.debug)
- lix.dev (lixPackageSets.lix_2_93.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_93.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_93.lix.doc)
- lix.man (lixPackageSets.lix_2_93.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.latest.colmena
- lixPackageSets.latest.lix
- lixPackageSets.latest.lix.debug
- lixPackageSets.latest.lix.dev
- lixPackageSets.latest.lix.devdoc
- lixPackageSets.latest.lix.doc
- lixPackageSets.latest.lix.man
- lixPackageSets.latest.nix-direnv
- lixPackageSets.latest.nix-eval-jobs
- lixPackageSets.latest.nix-fast-build
- lixPackageSets.latest.nix-fast-build.dist
- lixPackageSets.latest.nix-init
- lixPackageSets.latest.nix-update
- lixPackageSets.latest.nix-update.dist
- lixPackageSets.latest.nixpkgs-review
- lixPackageSets.latest.nixpkgs-review.dist
- lixPackageSets.latest.nixpkgs-reviewFull
- lixPackageSets.latest.nixpkgs-reviewFull.dist
- lixPackageSets.lix_2_93.colmena
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- lixPackageSets.lix_2_93.nix-init
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- lixPackageSets.lix_2_93.nixpkgs-review
- lixPackageSets.lix_2_93.nixpkgs-review.dist
- lixPackageSets.lix_2_93.nixpkgs-reviewFull
- lixPackageSets.lix_2_93.nixpkgs-reviewFull.dist
- localtunnel
- lua51Packages.luarocks-nix
- luarocks-nix (lua52Packages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdbook
- mdbook-cmdrun
- mdwatch
- meshlab
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_31, nixVersions.stable)
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-du
- nix-forecast
- nix-index
- nix-init
- nix-pin
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve
- nix-serve-ng
- nix-template
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_31.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_31.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_31.man, nixVersions.stable.man)
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_33)
- nixVersions.latest.dev (nixVersions.nix_2_33.dev)
- nixVersions.latest.doc (nixVersions.nix_2_33.doc)
- nixVersions.latest.man (nixVersions.nix_2_33.man)
- nixVersions.nix_2_28
- nixVersions.nix_2_28.debug
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixVersions.nix_2_32
- nixVersions.nix_2_32.dev
- nixVersions.nix_2_32.doc
- nixVersions.nix_2_32.man
- nixci
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- nixseparatedebuginfod2
- nixtract
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- oboete
- omnix
- onagre
- pop-launcher
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.nix-kernel
- python314Packages.nix-kernel.dist
- python314Packages.nix-prefetch-github
- python314Packages.nix-prefetch-github.dist
- python314Packages.nix-prefetch-github.man
- python314Packages.pymeshlab
- quick-webapps
- ragenix
- rofi-games
- sbomnix
- sbomnix.dist
- ssh-openpgp-auth
- sshd-openpgp-auth
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- tasks
- terranix
- tests.devShellTools.nixos
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.lib-tests
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- turnon
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- xdg-desktop-portal-cosmic
- xdg-desktop-portal-cosmic.debug
- xosd-xft
- zon2nix

---
### `aarch64-darwin`

  :fast_forward: 24 packages marked as broken and skipped:

- haskellPackages.hocker
- haskellPackages.hocker.data
- haskellPackages.hocker.doc
- haskellPackages.jenkinsPlugins2nix
- haskellPackages.jenkinsPlugins2nix.doc
- haskellPackages.nix-cache-server
- haskellPackages.nix-cache-server.doc
- haskellPackages.nix-freeze-tree
- haskellPackages.nix-tools
- haskellPackages.nix-tools.doc
- haskellPackages.nixfromnpm
- haskellPackages.nixfromnpm.data
- haskellPackages.nixfromnpm.doc
- haskellPackages.servant-nix
- haskellPackages.servant-nix.doc
- haskellPackages.yarn2nix
- haskellPackages.yarn2nix.doc
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-serve-ng.doc
- lixPackageSets.latest.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng.doc
- lixPackageSets.lix_2_93.nix-serve-ng
- lixPackageSets.lix_2_93.nix-serve-ng.doc
- nix-serve

  :x: 30 packages failed to build:

- libnixxml
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixtract
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 235 packages built:

- aba
- appvm
- attic-client
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin)
- celeste
- colmena
- comma
- common-updater-scripts
- corto
- crate2nix
- crush
- darwin.linux-builder
- darwin.linux-builder-x86_64
- devenv
- dhall-nix
- dhall-nixpkgs
- dub-to-nix
- dydisnix
- engage
- engage.doc
- evil-helix
- gcalcli
- gcalcli.dist
- gclient2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.dhall-nix
- haskellPackages.dhall-nix.doc
- haskellPackages.dhall-nixpkgs
- haskellPackages.dhall-nixpkgs.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.hnix
- haskellPackages.hnix.doc
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- nix-serve-ng (haskellPackages.nix-serve-ng)
- nix-serve-ng.doc (haskellPackages.nix-serve-ng.doc)
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hci.doc
- helix
- helix.doc
- hercules-ci-agent
- home-manager
- just
- just.doc
- just.man
- kabeljau
- kcl
- lix (lixPackageSets.lix_2_93.lix)
- lix.dev (lixPackageSets.lix_2_93.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_93.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_93.lix.doc)
- lix.man (lixPackageSets.lix_2_93.lix.man)
- lixPackageSets.latest.colmena
- lixPackageSets.latest.lix
- lixPackageSets.latest.lix.dev
- lixPackageSets.latest.lix.devdoc
- lixPackageSets.latest.lix.doc
- lixPackageSets.latest.lix.man
- lixPackageSets.latest.nix-direnv
- lixPackageSets.latest.nix-eval-jobs
- lixPackageSets.latest.nix-fast-build
- lixPackageSets.latest.nix-fast-build.dist
- lixPackageSets.latest.nix-init
- lixPackageSets.latest.nix-update
- lixPackageSets.latest.nix-update.dist
- lixPackageSets.latest.nixpkgs-review
- lixPackageSets.latest.nixpkgs-review.dist
- lixPackageSets.latest.nixpkgs-reviewFull
- lixPackageSets.latest.nixpkgs-reviewFull.dist
- lixPackageSets.lix_2_93.colmena
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- lixPackageSets.lix_2_93.nix-init
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- lixPackageSets.lix_2_93.nixpkgs-review
- lixPackageSets.lix_2_93.nixpkgs-review.dist
- lixPackageSets.lix_2_93.nixpkgs-reviewFull
- lixPackageSets.lix_2_93.nixpkgs-reviewFull.dist
- localtunnel
- lua51Packages.luarocks-nix
- luarocks-nix (lua52Packages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdbook
- mdbook-cmdrun
- mdwatch
- meshlab
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_31, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-forecast
- nix-index
- nix-init
- nix-pin
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-template
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_31.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_31.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_31.man, nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_33)
- nixVersions.latest.dev (nixVersions.nix_2_33.dev)
- nixVersions.latest.doc (nixVersions.nix_2_33.doc)
- nixVersions.latest.man (nixVersions.nix_2_33.man)
- nixVersions.nix_2_28
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixVersions.nix_2_32
- nixVersions.nix_2_32.dev
- nixVersions.nix_2_32.doc
- nixVersions.nix_2_32.man
- nixci
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- omnix
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.nix-kernel
- python314Packages.nix-kernel.dist
- python314Packages.nix-prefetch-github
- python314Packages.nix-prefetch-github.dist
- python314Packages.nix-prefetch-github.man
- python314Packages.pymeshlab
- ragenix
- sbomnix
- sbomnix.dist
- ssh-openpgp-auth
- sshd-openpgp-auth
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.lib-tests
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

---

Error logs: `x86_64-linux`

hydra
<pre>[2/2] 🌒 testsuite                   72s
[2/2] 🌓 testsuite                   73s
[2/2] 🌔 testsuite                   74s
[2/2] 🌕 testsuite                   75s
[2/2] 🌖 testsuite                   76s
[2/2] 🌗 testsuite                   77s
[2/2] 🌘 testsuite                   78s
[2/2] 🌑 testsuite                   79s
[2/2] 🌒 testsuite                   80s
[2/2] 🌓 testsuite                   81s
2/2 testsuite         OK             81.74s

Summary of Failures:

1/2 perlcritic FAIL            7.92s   exit status 2

Ok:                1
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---

Error logs: `aarch64-linux`

hydra
<pre>src/lib/Hydra/Plugin/GithubRefs.pm: split() called with a quoted pattern at line 86, column 17.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Plugin/GithubRefs.pm: split() called with a quoted pattern at line 89, column 27.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Plugin/GitlabPulls.pm: split() called with a quoted pattern at line 52, column 17.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Plugin/GitlabPulls.pm: split() called with a quoted pattern at line 55, column 27.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Controller/User.pm: split() called with a quoted pattern at line 109, column 23.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
src/lib/Hydra/Controller/User.pm: split() called with a quoted pattern at line 113, column 40.  The first argument to split() is a regex pattern, not a string (other than the space character special case). Use slashes to quote the pattern argument.  (Severity: 1)
stderr:
Executing perlcritic against /build/source

2/2 testsuite         OK             64.62s

Summary of Failures:

1/2 perlcritic FAIL           14.24s   exit status 2

Ok:                1
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---

Error logs: `aarch64-darwin`

libnixxml
<pre>============================================================================
# TOTAL: 6
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  5
# XPASS: 0
# ERROR: 0
============================================================================
See tests/draw/test-suite.log for debugging.
============================================================================
make[4]: *** [Makefile:990: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/nix/var/nix/builds/nix-80411-4003537385/source/tests/draw&#x27;
make[3]: *** [Makefile:1125: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-80411-4003537385/source/tests/draw&#x27;
make[2]: *** [Makefile:1233: check-am] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-80411-4003537385/source/tests/draw&#x27;
make[1]: *** [Makefile:363: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-80411-4003537385/source/tests&#x27;
make: *** [Makefile:397: check-recursive] Error 1</pre>

lixPackageSets.git.lix
<pre>FAILED ../tests/functional2/commands/test_build/test_reference_checks.py::test_regression_partial_build[files0]
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/commands/test_store_delete/test_unlink.py:17: installables from symlinks to darwin-fake-redirected store paths are broken
SKIPPED [1] ../tests/functional2/commands/test_store_delete/test_unlink.py:46: installables from symlinks to darwin-fake-redirected store paths are broken
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
SKIPPED [1] ../tests/functional2/build/test_fixed.py:107: TODO(Commentator2.0, 2025-10): Doesn&#x27;t work for some reason, f1 test is kept for now
SKIPPED [6] ../tests/functional2/testlib/fixtures/nix.py:291: darwin does not support full sandboxing
SKIPPED [1] ../tests/functional2/cli/test_completions.py:145: SKIP(Hufschmitt 2022-07): Options as CLI-flags currently don&#x27;t have completions
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
====== 2 failed, 728 passed, 15 skipped, 3 xfailed, 10 warnings in 28.94s ======

Ok:                114
Fail:              1
Skipped:           9

Full log written to /nix/var/nix/builds/nix-80432-4113619676/source/build/meson-logs/testlog.txt</pre>

nixtract
<pre>---- src/nix/narinfo.rs - nix::narinfo::NarInfo::fetch (line 51) stdout ----
Test executable failed (exit status: 101).

stderr:

thread &#x27;reqwest-internal-sync-runtime&#x27; (10712919) panicked at /nix/var/nix/builds/nix-80488-557385687/nixtract-0.3.0-vendor/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; (10712918) panicked at /nix/var/nix/builds/nix-80488-557385687/nixtract-0.3.0-vendor/reqwest-0.11.27/src/blocking/client.rs:1215:5:
event loop thread panicked

failures:
    src/nix/narinfo.rs - nix::narinfo::NarInfo::fetch (line 51)

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.34s

error: doctest failed, to rerun pass `--doc`</pre>
