From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luajit_openresty: add riscv64 support
Date: Tue, 29 Sep 2026 06:54:23 +0000
Message-ID: <567986.c5885236291@nixpkgs.nixlore.dev>
In-Reply-To: <567986@nixpkgs.nixlore.dev>
References: <567986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567986#issuecomment-5885236291
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b480692`](https://github.com/Defelo/nixpkgs-review-gha/commit/b480692dc596f1b9524f66d7cf50dbfcd533fae9))

Command: `nixpkgs-review pr 567986`
Commit: [`ea8f81c9f422027e2a832bf27ac1c7ecc3b7d4cb`](https://github.com/NixOS/nixpkgs/commit/ea8f81c9f422027e2a832bf27ac1c7ecc3b7d4cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea8f81c9f422027e2a832bf27ac1c7ecc3b7d4cb..pull/567986/head))
Merge: [`58c2f38a64462392725262133ad8b4fe956f9dd5`](https://github.com/NixOS/nixpkgs/commit/58c2f38a64462392725262133ad8b4fe956f9dd5)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/36531920444/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- emiluaPlugins.qt6

  :white_check_mark: 9 packages built:

- emilua (emiluaPlugins.emilua)
- emiluaPlugins.botan
- emiluaPlugins.beast
- emiluaPlugins.bech32
- emiluaPlugins.secp256k1
- emiluaPlugins.tdlib
- emiluaPlugins.this-thread
- luajit_openresty
- emiluaPlugins.qt5

---
### `aarch64-linux`

  :x: 1 package failed to build:

- emiluaPlugins.qt6

  :white_check_mark: 9 packages built:

- emilua (emiluaPlugins.emilua)
- emiluaPlugins.botan
- emiluaPlugins.beast
- emiluaPlugins.bech32
- emiluaPlugins.secp256k1
- emiluaPlugins.tdlib
- emiluaPlugins.this-thread
- luajit_openresty
- emiluaPlugins.qt5

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- luajit_openresty
