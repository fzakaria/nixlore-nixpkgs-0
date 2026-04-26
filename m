From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: fetch tags reproducibly and allow unstable version package to use `git describe`
Date: Sun, 26 Apr 2026 20:21:48 +0000
Message-ID: <466743.c4322919500@nixpkgs.nixlore.dev>
In-Reply-To: <466743@nixpkgs.nixlore.dev>
References: <466743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466743#issuecomment-4322919500
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466743`
Commit: [`01e6c1402fe76de997bede2f1a3ef1799ed50128`](https://github.com/NixOS/nixpkgs/commit/01e6c1402fe76de997bede2f1a3ef1799ed50128) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01e6c1402fe76de997bede2f1a3ef1799ed50128..pull/466743/head))
Merge: [`985769779ba16c9b104c43d4f328b313943e09e8`](https://github.com/NixOS/nixpkgs/commit/985769779ba16c9b104c43d4f328b313943e09e8)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/24961877631

---
### `x86_64-linux`

  :white_check_mark: 103 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lidarr
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- meshlab
- mlv-app
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nixpkgs-manual
- nixtamal
- nixtamal.bin
- nixtamal.data
- nixtamal.doc
- nixtamal.lib
- nixtamal.man
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist
- python314Packages.pymeshlab
- radarr
- sonarr
- sus-compiler
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-unstable-version
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- xosd-xft

---
### `aarch64-linux`

  :white_check_mark: 100 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lidarr
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- meshlab
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nixpkgs-manual
- nixtamal
- nixtamal.bin
- nixtamal.data
- nixtamal.doc
- nixtamal.lib
- nixtamal.man
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist
- python314Packages.pymeshlab
- radarr
- sonarr
- sus-compiler
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-unstable-version
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- xosd-xft

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 15 packages failed to build:

- cabal2nix
- lidarr
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- radarr
- sonarr

  :white_check_mark: 83 packages built:

- bundix
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- localtunnel
- lon
- mdwatch
- meshlab
- nim_lk
- nix-prefetch-git
- nix-update
- nix-update.dist
- nixpkgs-manual
- nixtamal
- nixtamal.bin
- nixtamal.data
- nixtamal.doc
- nixtamal.lib
- nixtamal.man
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist
- python314Packages.pymeshlab
- sus-compiler
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-unstable-version
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater

---

Error logs: `x86_64-darwin`

lidarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 207 KiB 402 modules
webpack 5.95.0 compiled successfully in 158251 ms
✨  Done in 168.55s.
Finished dotnetBuildHook
buildPhase completed in 8 minutes 24 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-7676-1917042836/source-patched/_tests/net8.0/osx-x64/Lidarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

radarr
<pre>        modules by path ./frontend/src/Styles/Variables/*.js 1.52 KiB 2 modules
      + 5 modules
    + 7 modules
  css modules 230 KiB 420 modules
webpack 5.95.0 compiled successfully in 290267 ms
✨  Done in 301.32s.
Finished dotnetBuildHook
buildPhase completed in 10 minutes 36 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-7676-1917042849/source-patched/_tests/net8.0/osx-x64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

sonarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 212 KiB 400 modules
webpack 5.95.0 compiled successfully in 194648 ms
✨  Done in 207.14s.
Finished dotnetBuildHook
buildPhase completed in 9 minutes 48 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-7676-1917042857/source-patched/_tests/net8.0/osx-x64/Sonarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

- cabal2nix
- lidarr
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- radarr
- sonarr

  :white_check_mark: 89 packages built:

- bundix
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- localtunnel
- lon
- mdwatch
- meshlab
- nim_lk
- nix-prefetch-git
- nix-update
- nix-update.dist
- nixpkgs-manual
- nixtamal
- nixtamal.bin
- nixtamal.data
- nixtamal.doc
- nixtamal.lib
- nixtamal.man
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist
- python314Packages.pymeshlab
- sus-compiler
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-unstable-version
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater

---

Error logs: `aarch64-darwin`

lidarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 207 KiB 402 modules
webpack 5.95.0 compiled successfully in 113202 ms
✨  Done in 118.94s.
Finished dotnetBuildHook
buildPhase completed in 3 minutes 34 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-3742-3663676233/source-patched/_tests/net8.0/osx-arm64/Lidarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

radarr
<pre>        modules by path ./frontend/src/Styles/Variables/*.js 1.52 KiB 2 modules
      + 5 modules
    + 7 modules
  css modules 230 KiB 420 modules
webpack 5.95.0 compiled successfully in 91959 ms
✨  Done in 96.18s.
Finished dotnetBuildHook
buildPhase completed in 3 minutes 9 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-3742-3663676250/source-patched/_tests/net8.0/osx-arm64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

sonarr
<pre>    https (ignored) 15 bytes [built] [code generated]
    http (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 212 KiB 400 modules
webpack 5.95.0 compiled successfully in 52905 ms
✨  Done in 55.70s.
Finished dotnetBuildHook
buildPhase completed in 2 minutes 15 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-3742-3663676251/source-patched/_tests/net8.0/osx-arm64/Sonarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
</pre>
