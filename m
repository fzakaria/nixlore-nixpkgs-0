From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php8*Extensions.imagick: 3.8.0 -> 3.8.1
Date: Wed, 28 Jan 2026 13:18:24 +0000
Message-ID: <484709.c3811266143@nixpkgs.nixlore.dev>
In-Reply-To: <484709@nixpkgs.nixlore.dev>
References: <484709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484709#issuecomment-3811266143
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#484709](https://github.com/NixOS/nixpkgs/pull/484709)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484709`
Commit: [`dcedae9a367f4809c7d9d9cd7b80bb2bda7e303e`](https://github.com/NixOS/nixpkgs/commit/dcedae9a367f4809c7d9d9cd7b80bb2bda7e303e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcedae9a367f4809c7d9d9cd7b80bb2bda7e303e..pull/484709/head))
Merge: [`4c3ddd9774eb515c82df6c55fd50e38ce645329f`](https://github.com/NixOS/nixpkgs/commit/4c3ddd9774eb515c82df6c55fd50e38ce645329f)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/21439157508

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 5 packages built:

- movim
- php82Extensions.imagick
- php83Extensions.imagick
- phpExtensions.imagick (php84Extensions.imagick)
- php85Extensions.imagick

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 5 packages built:

- movim
- php82Extensions.imagick
- php83Extensions.imagick
- phpExtensions.imagick (php84Extensions.imagick)
- php85Extensions.imagick

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 5 packages built:

- movim
- php82Extensions.imagick
- php83Extensions.imagick
- phpExtensions.imagick (php84Extensions.imagick)
- php85Extensions.imagick

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 5 packages built:

- movim
- php82Extensions.imagick
- php83Extensions.imagick
- phpExtensions.imagick (php84Extensions.imagick)
- php85Extensions.imagick
