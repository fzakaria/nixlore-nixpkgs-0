From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: refactor top-level definitions
Date: Tue, 27 Jan 2026 17:37:08 +0000
Message-ID: <483987.c3806552518@nixpkgs.nixlore.dev>
In-Reply-To: <483987@nixpkgs.nixlore.dev>
References: <483987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483987#issuecomment-3806552518
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483987 --package nixosTests.php85 --package nixosTests.php84 --package n98-magerun2 --package php82Packages.psalm --package nixosTests.php82 --package nixosTests.php83`
Commit: `73aa105e084368a92c98cd399d0e6c0d2683eaca`

---
### `x86_64-linux`

  :white_check_mark: 16 tests built:

- nixosTests.php82.fpm
- nixosTests.php82.fpm-modular
- nixosTests.php82.httpd
- nixosTests.php82.pcre
- nixosTests.php83.fpm
- nixosTests.php83.fpm-modular
- nixosTests.php83.httpd
- nixosTests.php83.pcre
- nixosTests.php84.fpm
- nixosTests.php84.fpm-modular
- nixosTests.php84.httpd
- nixosTests.php84.pcre
- nixosTests.php85.fpm
- nixosTests.php85.fpm-modular
- nixosTests.php85.httpd
- nixosTests.php85.pcre

  :white_check_mark: 2 packages built:

- n98-magerun2
- php82Packages.psalm
