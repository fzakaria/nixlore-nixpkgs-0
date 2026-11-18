From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: update 11, 17, 21 and 25 for CVE-2026-114938
Date: Wed, 18 Nov 2026 10:51:16 +0000
Message-ID: <589861.c6976358639@nixpkgs.nixlore.dev>
In-Reply-To: <589861@nixpkgs.nixlore.dev>
References: <589861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589861#issuecomment-6976358639
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589861`
Commit: [`1772d4499c80dab01b93f2e2003fccb95f8d4fb6`](https://github.com/NixOS/nixpkgs/commit/1772d4499c80dab01b93f2e2003fccb95f8d4fb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1772d4499c80dab01b93f2e2003fccb95f8d4fb6..pull/589861/head))
Merge: [`d52ac78ded7699a8da8edcc8221becdff66c7669`](https://github.com/NixOS/nixpkgs/commit/d52ac78ded7699a8da8edcc8221becdff66c7669)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/44282802599/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- corretto21 (javaPackages.compiler.corretto21)
- corretto17 (javaPackages.compiler.corretto17)
- corretto25 (javaPackages.compiler.corretto25)

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- corretto21 (javaPackages.compiler.corretto21)
- corretto17 (javaPackages.compiler.corretto17)
- corretto25 (javaPackages.compiler.corretto25)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
