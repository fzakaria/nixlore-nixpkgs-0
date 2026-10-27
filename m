From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule.goModules: enable strictDeps, __structuredAttrs
Date: Tue, 27 Oct 2026 23:20:30 +0000
Message-ID: <555294.c6456015751@nixpkgs.nixlore.dev>
In-Reply-To: <555294@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294#issuecomment-6456015751
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555294 --tests`
Commit: `beae1d1b683692b0985e0f9d41ae36767336d471`

---
### `aarch64-darwin`

  ✅ 1 test built:

- nixpkgs-manual.tests.manpage-urls

  ✅ 12 packages built:

- nixpkgs-manual
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchgit.prefetch-git-no-add-path
- tests.go.goModules.deleteVendor
- tests.go.goModules.env
- tests.go.goModules.modPostBuild
- tests.go.goModules.modRoot
- tests.go.goModules.overrideModAttrs
- tests.go.goModules.patches
- tests.go.goModules.proxyVendor
- tests.go.goModules.proxyVendor-modRoot
