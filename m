From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.29.4 -> 1.29.6
Date: Tue, 07 Apr 2026 07:43:56 +0000
Message-ID: <507266.c4197351357@nixpkgs.nixlore.dev>
In-Reply-To: <507266@nixpkgs.nixlore.dev>
References: <507266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507266#issuecomment-4197351357
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507266 --package mailpit --package mailpit.passthru.tests`
Commit: [`ae36efc61c78ec5d05a0e4f74dc6bfe1d8e13404`](https://github.com/NixOS/nixpkgs/commit/ae36efc61c78ec5d05a0e4f74dc6bfe1d8e13404) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae36efc61c78ec5d05a0e4f74dc6bfe1d8e13404..pull/507266/head))
Merge: [`5454924d539a0a835dda3633956ac6e551311b59`](https://github.com/NixOS/nixpkgs/commit/5454924d539a0a835dda3633956ac6e551311b59)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/24069847078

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
