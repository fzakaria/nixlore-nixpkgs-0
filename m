From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nixVersions.nix_2_28: 2.28.4 -> 2.28.5
Date: Thu, 04 Sep 2025 13:46:44 +0000
Message-ID: <440074.r3185409636@nixpkgs.nixlore.dev>
In-Reply-To: <440074@nixpkgs.nixlore.dev>
References: <440074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440074#pullrequestreview-3185409636
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440074`
Commit: `98f7229a734b6972d4339cea32b02f645c82c5d7`

---
### `x86_64-linux`

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :white_check_mark: 157 packages built:

- appvm
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- chirpstack-concentratord
- colmena
- comma
- common-updater-scripts
- crate2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hercules-ci-agent
- home-manager
- hydra
- hydra.doc
- kcl
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mlv-app
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixForLinking, nixVersions.latest, nixVersions.nix_2_28, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-eval-jobs
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-index
- nix-init
- nix-pin
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python312Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python312Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python312Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-template
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixForLinking.dev, nixVersions.latest.dev, nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixForLinking.doc, nixVersions.latest.doc, nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixForLinking.man, nixVersions.latest.man, nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixStatic
- nixStatic.debug
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixt
- nixt.dev
- nixtract
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- npins
- nps
- nuget-to-json
- nuget-to-nix
- nurl
- nvfetcher
- omnix
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nix-prefetch-github
- python313Packages.nix-prefetch-github.dist
- python313Packages.nix-prefetch-github.man
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.devShellTools.nixos
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
