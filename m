From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] phpPackages.imagick: 3.8.0 -> 3.8.1
Date: Sat, 21 Feb 2026 16:34:58 +0000
Message-ID: <492801.c3939060912@nixpkgs.nixlore.dev>
In-Reply-To: <492801@nixpkgs.nixlore.dev>
References: <492801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492801#issuecomment-3939060912
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492801`
Commit: [`f7a3571b14571f21ed98ba7ab29e4cffef986960`](https://github.com/NixOS/nixpkgs/commit/f7a3571b14571f21ed98ba7ab29e4cffef986960) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7a3571b14571f21ed98ba7ab29e4cffef986960..pull/492801/head))
Merge: [`ca46afea180e800d7a491895ba89ec6dc392c70d`](https://github.com/NixOS/nixpkgs/commit/ca46afea180e800d7a491895ba89ec6dc392c70d)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/22260140234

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
### `x86_64-darwin` (sandbox = false)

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
### `aarch64-darwin` (sandbox = false)

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 5 packages built:

- movim
- php82Extensions.imagick
- php83Extensions.imagick
- phpExtensions.imagick (php84Extensions.imagick)
- php85Extensions.imagick
