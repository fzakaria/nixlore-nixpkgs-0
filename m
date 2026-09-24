From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsecretspec: rename from secretspec-ffi; update to 0.21.0
Date: Thu, 24 Sep 2026 20:35:46 +0000
Message-ID: <566390.c5821824895@nixpkgs.nixlore.dev>
In-Reply-To: <566390@nixpkgs.nixlore.dev>
References: <566390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566390#issuecomment-5821824895
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566390`
Commit: [`022d6b7afd662e908a829bd3596b392b64aa91a8`](https://github.com/NixOS/nixpkgs/commit/022d6b7afd662e908a829bd3596b392b64aa91a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/022d6b7afd662e908a829bd3596b392b64aa91a8..pull/566390/head))
Merge: [`e6c7f3417679efe3bab625a7a9869ce4c8cd6523`](https://github.com/NixOS/nixpkgs/commit/e6c7f3417679efe3bab625a7a9869ce4c8cd6523)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/36051202825/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- secretspec-ffi

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- libsecretspec-resolver

  :white_check_mark: 2 packages built:

- libsecretspec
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
