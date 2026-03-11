From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mailpit: 1.29.2 -> 1.29.3
Date: Wed, 11 Mar 2026 22:01:43 +0000
Message-ID: <499037.c4042520831@nixpkgs.nixlore.dev>
In-Reply-To: <499037@nixpkgs.nixlore.dev>
References: <499037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499037#issuecomment-4042520831
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499037 --package mailpit --package mailpit.passthru.tests`
Commit: [`65797f0116202ecdd9adcbd0b8898e08c7c3b4f3`](https://github.com/NixOS/nixpkgs/commit/65797f0116202ecdd9adcbd0b8898e08c7c3b4f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65797f0116202ecdd9adcbd0b8898e08c7c3b4f3..pull/499037/head))
Merge: [`9a7de4e231a166dfabd024708acdb460c54dc190`](https://github.com/NixOS/nixpkgs/commit/9a7de4e231a166dfabd024708acdb460c54dc190)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22976142805

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version
