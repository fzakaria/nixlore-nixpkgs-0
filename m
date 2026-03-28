From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.29.3 -> 1.29.4
Date: Sat, 28 Mar 2026 18:53:08 +0000
Message-ID: <504435.c4148611974@nixpkgs.nixlore.dev>
In-Reply-To: <504435@nixpkgs.nixlore.dev>
References: <504435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504435#issuecomment-4148611974
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504435 --package mailpit --package mailpit.passthru.tests`
Commit: [`d57c7bbe9974cd1ea806be8b7767368fc272b3c5`](https://github.com/NixOS/nixpkgs/commit/d57c7bbe9974cd1ea806be8b7767368fc272b3c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d57c7bbe9974cd1ea806be8b7767368fc272b3c5..pull/504435/head))
Merge: [`9e2a361f7d0dfb41f3c9e10edefb7841f549f85d`](https://github.com/NixOS/nixpkgs/commit/9e2a361f7d0dfb41f3c9e10edefb7841f549f85d)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23691796079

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
