From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.54.0 -> 3.54.1
Date: Mon, 23 Nov 2026 04:40:09 +0000
Message-ID: <585237.c7091770180@nixpkgs.nixlore.dev>
In-Reply-To: <585237@nixpkgs.nixlore.dev>
References: <585237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585237#issuecomment-7091770180
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585237 --package sqlite --package sqlite.tests`
Commit: `a52f74f45b6ff4ac0fc6ed0ce24b1c6495560966`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- sqlite.tests.sqlalchemy
- sqlite.tests.tinysparql

  :white_check_mark: 4 packages built:

- sqlite
- sqlite.tests.sqldiff
- sqlite.tests.sqlite-analyzer
- sqlite.tests.sqlite-rsync
