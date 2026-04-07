From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mailpit: 1.29.4 -> 1.29.6
Date: Tue, 07 Apr 2026 09:02:06 +0000
Message-ID: <507530.c4197795990@nixpkgs.nixlore.dev>
In-Reply-To: <507530@nixpkgs.nixlore.dev>
References: <507530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507530#issuecomment-4197795990
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507530 --package mailpit --package mailpit.passthru.tests`
Commit: [`e839b0a592913a6fa548437b0dc7e38e69bf1031`](https://github.com/NixOS/nixpkgs/commit/e839b0a592913a6fa548437b0dc7e38e69bf1031) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e839b0a592913a6fa548437b0dc7e38e69bf1031..pull/507530/head))
Merge: [`8385f776003589dfd55d58eee8880aefb012f70a`](https://github.com/NixOS/nixpkgs/commit/8385f776003589dfd55d58eee8880aefb012f70a)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/24072721132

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
