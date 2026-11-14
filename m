From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unrar-free: 0.3.4 -> 0.4.0
Date: Sat, 14 Nov 2026 15:09:29 +0000
Message-ID: <587933.c6879430154@nixpkgs.nixlore.dev>
In-Reply-To: <587933@nixpkgs.nixlore.dev>
References: <587933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587933#issuecomment-6879430154
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587933 --tests --skip-package amethyst-mod-manager --skip-package amethyst-mod-manager-unfree`
Commit: [`44f04f3b382f5c97e2113aa3f73baadf4002a072`](https://github.com/NixOS/nixpkgs/commit/44f04f3b382f5c97e2113aa3f73baadf4002a072) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44f04f3b382f5c97e2113aa3f73baadf4002a072..pull/587933/head))
Merge: [`8f97ff3ee7eaf9cf34bc6dc65b2069b6efd4164b`](https://github.com/NixOS/nixpkgs/commit/8f97ff3ee7eaf9cf34bc6dc65b2069b6efd4164b)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/43607946327/attempts/1

---
### `x86_64-linux`
:white_check_mark: 3 tests built:

- shelfmark.tests.shelfmark
- winetricks.tests.wow64-full
- winetricks.tests.wow64-minimal
:white_check_mark: 8 packages built:

- lug-helper
- shelfmark
- protontricks
- unrar-free
- vinegar
- winetricks
- nero-umu
- vtfedit

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- lug-helper
- unrar-free
- vtfedit
- winetricks
- shelfmark
:grey_question: 1 package not supported on this runner:

- shelfmark.tests.shelfmark

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- shelfmark
- unrar-free
- winetricks
:grey_question: 1 package not supported on this runner:

- shelfmark.tests.shelfmark
