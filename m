From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.28.3 -> 1.29.2
Date: Sat, 28 Feb 2026 05:31:35 +0000
Message-ID: <494973.c3976433601@nixpkgs.nixlore.dev>
In-Reply-To: <494973@nixpkgs.nixlore.dev>
References: <494973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494973#issuecomment-3976433601
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494973 --package mailpit --package mailpit.passthru.tests`
Commit: [`213a4667937e81592c9fae174e9f53c3e6485e4b`](https://github.com/NixOS/nixpkgs/commit/213a4667937e81592c9fae174e9f53c3e6485e4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/213a4667937e81592c9fae174e9f53c3e6485e4b..pull/494973/head))
Merge: [`b38a7f7abbe0c08af1032a41b5bcf915fd393e63`](https://github.com/NixOS/nixpkgs/commit/b38a7f7abbe0c08af1032a41b5bcf915fd393e63)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22513759209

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

  :x: 3 packages failed to build:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version
