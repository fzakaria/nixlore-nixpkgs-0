From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: set SYSTEMD_LOCALE_DIRECTORY to /run/current-system/sw/lib/locale
Date: Sat, 14 Nov 2026 20:59:46 +0000
Message-ID: <588148.c6884120392@nixpkgs.nixlore.dev>
In-Reply-To: <588148@nixpkgs.nixlore.dev>
References: <588148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588148#issuecomment-6884120392
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 588148 -p nixosTests.systemd-localed`
Commit: [`49bc1d5728d3195bd4dfe51c93c0a1d9bc010234`](https://github.com/NixOS/nixpkgs/commit/49bc1d5728d3195bd4dfe51c93c0a1d9bc010234) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/49bc1d5728d3195bd4dfe51c93c0a1d9bc010234..pull/588148/head))
Merge: [`72646d2c5fd3221313d25267f5a48412f1c2628e`](https://github.com/NixOS/nixpkgs/commit/72646d2c5fd3221313d25267f5a48412f1c2628e)

Logs: https://github.com/Malix-Labs/nixpkgs-review-gha/actions/runs/43640052892/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.systemd-localed

---
### `aarch64-linux`

  :grey_question: 1 package not supported on this runner:

- nixosTests.systemd-localed

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :grey_question: 1 package not supported on this runner:

- nixosTests.systemd-localed
