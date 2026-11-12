From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/icosa-gallery:init; icosa-gallery: init at 0-unstable-2026-11-04
Date: Thu, 12 Nov 2026 10:02:42 +0000
Message-ID: <586836.c6820581109@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836#issuecomment-6820581109
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 586836 -a icosa-gallery.tests`
Commit: [`8b9b1fa0ec30d951fff521f2e492e2b7d46da4a3`](https://github.com/NixOS/nixpkgs/commit/8b9b1fa0ec30d951fff521f2e492e2b7d46da4a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b9b1fa0ec30d951fff521f2e492e2b7d46da4a3..pull/586836/head))
Merge: [`3f843d609c5387f6da250799e0f8389bad31d248`](https://github.com/NixOS/nixpkgs/commit/3f843d609c5387f6da250799e0f8389bad31d248)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/43195202623/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- python313Packages.django-simple-math-captcha
- python313Packages.ixxy-email-logger

  :white_check_mark: 16 packages built:

- icosa-gallery
- icosa-gallery.tests.icosa-gallery
- open-blocks
- open-brush
- python313Packages.django-admin-tools
- python313Packages.django-async-extensions
- python313Packages.django-constance
- python313Packages.django-honeypot
- python313Packages.enforced-permissions
- python314Packages.django-admin-tools
- python314Packages.django-async-extensions
- python314Packages.django-constance
- python314Packages.django-honeypot
- python314Packages.django-simple-math-captcha
- python314Packages.enforced-permissions
- python314Packages.ixxy-email-logger

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- icosa-gallery.tests.icosa-gallery
- python313Packages.django-simple-math-captcha
- python313Packages.ixxy-email-logger

  :white_check_mark: 13 packages built:

- icosa-gallery
- python313Packages.django-admin-tools
- python313Packages.django-async-extensions
- python313Packages.django-constance
- python313Packages.django-honeypot
- python313Packages.enforced-permissions
- python314Packages.django-admin-tools
- python314Packages.django-async-extensions
- python314Packages.django-constance
- python314Packages.django-honeypot
- python314Packages.django-simple-math-captcha
- python314Packages.enforced-permissions
- python314Packages.ixxy-email-logger
