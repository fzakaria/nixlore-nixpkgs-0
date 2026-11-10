From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Tue, 10 Nov 2026 23:23:54 +0000
Message-ID: <584737.c6782087433@nixpkgs.nixlore.dev>
In-Reply-To: <584737@nixpkgs.nixlore.dev>
References: <584737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584737#issuecomment-6782087433
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584737`
Commit: `5b560053323fbaad9b1d9c023d83a63b8045ccf7`

---
### `x86_64-linux`

  ✅ 62 packages built:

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
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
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
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.header
- tests.go.goModules.deleteVendor
- tests.go.goModules.env
- tests.go.goModules.modPostBuild
- tests.go.goModules.modRoot
- tests.go.goModules.overrideModAttrs
- tests.go.goModules.patches
- tests.go.goModules.proxyVendor
- tests.go.goModules.proxyVendor-modRoot
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v5_gvs
- tests.pnpm.pnpm_12_v4
- tests.prefer-remote-fetch.fetchgit
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.testers.runCommand.bork
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_12_v5
