From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanodbc: fix build with cmake4, mark as broken on darwin
Date: Sat, 25 Oct 2025 19:11:59 +0000
Message-ID: <455607.c3447456406@nixpkgs.nixlore.dev>
In-Reply-To: <455607@nixpkgs.nixlore.dev>
References: <455607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455607#issuecomment-3447456406
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455607`
Commit: [`b466f5f870f891b40399ca394f48e73adb21f819`](https://github.com/NixOS/nixpkgs/commit/b466f5f870f891b40399ca394f48e73adb21f819) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b466f5f870f891b40399ca394f48e73adb21f819..pull/455607/head))
Merge: [`f7ccae4db300650ecf88b81e6f11e0a097ac30ba`](https://github.com/NixOS/nixpkgs/commit/f7ccae4db300650ecf88b81e6f11e0a097ac30ba)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18807246059

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- irods
- irods-icommands

  :white_check_mark: 1 package built:

- nanodbc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- irods
- irods-icommands

  :white_check_mark: 1 package built:

- nanodbc

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
