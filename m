From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Tue, 03 Nov 2026 07:11:50 +0000
Message-ID: <573917.c6597675681@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#issuecomment-6597675681
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573917 --tests`
Commit: `f2cb9651a19c59e40f11878bfda401f2385bfb19`

---
### `aarch64-darwin`

  ✅ 10 tests built:

- lunasvg.tests.cmake-config (pkgConfigCheckHook.tests.lunasvg.tests.cmake-config)
- nixpkgs-manual.tests.manpage-urls
- pkgConfigCheckHook.tests.check-module
- pkgConfigCheckHook.tests.check-module-dev-output
- pkgConfigCheckHook.tests.check-modules
- pkgConfigCheckHook.tests.check-modules-no-structured-attrs
- pkgConfigCheckHook.tests.dont-check-version
- pkgConfigCheckHook.tests.fail-empty-modules
- pkgConfigCheckHook.tests.fail-missing-module
- pkgConfigCheckHook.tests.fail-version-mismatch

  ✅ 5 packages built:

- clickhouse-cpp
- lunasvg (pkgConfigCheckHook.tests.lunasvg)
- nixpkgs-manual
- pkgConfigCheckHook
- vtm
