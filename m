From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsecretspec: rename from secretspec-ffi; update to 0.21.0
Date: Mon, 28 Sep 2026 17:52:35 +0000
Message-ID: <566390.c5875528814@nixpkgs.nixlore.dev>
In-Reply-To: <566390@nixpkgs.nixlore.dev>
References: <566390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566390#issuecomment-5875528814
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566390`
Commit: [`022d6b7afd662e908a829bd3596b392b64aa91a8`](https://github.com/NixOS/nixpkgs/commit/022d6b7afd662e908a829bd3596b392b64aa91a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/022d6b7afd662e908a829bd3596b392b64aa91a8..pull/566390/head))
Merge: [`9eb34122ba63d7a571f9d602bb71052d2f374ae0`](https://github.com/NixOS/nixpkgs/commit/9eb34122ba63d7a571f9d602bb71052d2f374ae0)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/36455402244/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- secretspec-ffi

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- libsecretspec
- libsecretspec-resolver
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- secretspec-ffi

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- libsecretspec
- libsecretspec-resolver
- nixpkgs-manual

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- secretspec-ffi

  :white_check_mark: 3 packages built:

- libsecretspec
- libsecretspec-resolver
- nixpkgs-manual
