From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 30.4.0 -> 31.0.0
Date: Mon, 29 Jun 2026 14:04:13 +0000
Message-ID: <534554.c4833447826@nixpkgs.nixlore.dev>
In-Reply-To: <534554@nixpkgs.nixlore.dev>
References: <534554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534554#issuecomment-4833447826
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#534554](https://github.com/NixOS/nixpkgs/pull/534554)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 534554`
Commit: [`3f0e6ecde123ed0be850c83513d511c64cdb51ad`](https://github.com/NixOS/nixpkgs/commit/3f0e6ecde123ed0be850c83513d511c64cdb51ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f0e6ecde123ed0be850c83513d511c64cdb51ad..pull/534554/head))
Merge: [`1870e74a693575563902d8967839ac1b8fb05d48`](https://github.com/NixOS/nixpkgs/commit/1870e74a693575563902d8967839ac1b8fb05d48)

Logs: https://github.com/TomaSajt/nixpkgs-review-gha/actions/runs/28374217958/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- auto-editor

---
### `aarch64-linux`

  :x: 1 package failed to build:

- auto-editor

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- auto-editor

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- auto-editor

Build failure log:
```
mv: cannot stat 'tests/unit.nim': No such file or directory
```
