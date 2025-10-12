From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: use --cross-compile-prefix to skip strerror tests
Date: Sun, 12 Oct 2025 22:31:29 +0000
Message-ID: <451454.c3395425406@nixpkgs.nixlore.dev>
In-Reply-To: <451454@nixpkgs.nixlore.dev>
References: <451454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451454#issuecomment-3395425406
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451454`
Commit: `c2e5ce46296c5ffd7d0342d9353f853e337ec7bf`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 3 packages built:

- lixStatic
- lixStatic.dev
- tests.cross.mbuffer

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 2 packages built:

- lixStatic
- lixStatic.dev

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- lixStatic
- lixStatic.dev
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- lixStatic
- lixStatic.dev
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
