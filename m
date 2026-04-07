From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mailpit: 1.29.3 -> 1.29.4
Date: Tue, 07 Apr 2026 07:53:22 +0000
Message-ID: <507509.c4197399241@nixpkgs.nixlore.dev>
In-Reply-To: <507509@nixpkgs.nixlore.dev>
References: <507509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507509#issuecomment-4197399241
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507509 --package mailpit --package mailpit.passthru.tests`
Commit: [`d11ae54bd85bdefe92e16489632371d221153a71`](https://github.com/NixOS/nixpkgs/commit/d11ae54bd85bdefe92e16489632371d221153a71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d11ae54bd85bdefe92e16489632371d221153a71..pull/507509/head))
Merge: [`85b7491064cca28fb3f7066e83bfe9596b7b317e`](https://github.com/NixOS/nixpkgs/commit/85b7491064cca28fb3f7066e83bfe9596b7b317e)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/24070242986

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
