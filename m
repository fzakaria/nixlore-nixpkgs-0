From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: update 11, 17, 21 and 25 for CVE-2026-114938
Date: Wed, 18 Nov 2026 13:18:50 +0000
Message-ID: <589861.c6979738614@nixpkgs.nixlore.dev>
In-Reply-To: <589861@nixpkgs.nixlore.dev>
References: <589861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589861#issuecomment-6979738614
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589861`
Commit: [`901a5c2b86d03f8c15fc6d0e5606e5a270c509ba`](https://github.com/NixOS/nixpkgs/commit/901a5c2b86d03f8c15fc6d0e5606e5a270c509ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/901a5c2b86d03f8c15fc6d0e5606e5a270c509ba..pull/589861/head))
Merge: [`72cc88dfd177bf9e592f2ed9b7f7cb9ffc2351f0`](https://github.com/NixOS/nixpkgs/commit/72cc88dfd177bf9e592f2ed9b7f7cb9ffc2351f0)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/44295417830/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- corretto21 (javaPackages.compiler.corretto21)
- corretto25 (javaPackages.compiler.corretto25)

  :white_check_mark: 1 package built:

- corretto17 (javaPackages.compiler.corretto17)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- corretto21 (javaPackages.compiler.corretto21)
- corretto25 (javaPackages.compiler.corretto25)

  :white_check_mark: 1 package built:

- corretto17 (javaPackages.compiler.corretto17)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
