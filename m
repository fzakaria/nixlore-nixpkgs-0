From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libargs: 6.4.9 -> 6.6.0, json-tui: fix linux build
Date: Sun, 26 Jul 2026 12:21:05 +0000
Message-ID: <514868.c5083439983@nixpkgs.nixlore.dev>
In-Reply-To: <514868@nixpkgs.nixlore.dev>
References: <514868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514868#issuecomment-5083439983
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 514868`
Commit: [`ea534133ccae18029d605506cf40736bd1a9b616`](https://github.com/NixOS/nixpkgs/commit/ea534133ccae18029d605506cf40736bd1a9b616) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea534133ccae18029d605506cf40736bd1a9b616..pull/514868/head))
Merge: [`7d1c7c87edfef666e0c15aed8cc7115d6883c612`](https://github.com/NixOS/nixpkgs/commit/7d1c7c87edfef666e0c15aed8cc7115d6883c612)

Triggered by @afh (16507)
Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/30201666166/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- json-tui
:white_check_mark: 5 packages built:

- appimageupdate
- appimageupdate-qt
- libargs
- luaformatter
- zsync2

---
### `aarch64-linux`
:x: 1 package failed to build:

- json-tui
:white_check_mark: 5 packages built:

- appimageupdate
- appimageupdate-qt
- libargs
- luaformatter
- zsync2

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 3 packages built:

- json-tui
- libargs
- luaformatter
