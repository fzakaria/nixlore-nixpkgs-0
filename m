From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reindeer: fix build with system libraries, skip rlimit test on darwin
Date: Tue, 17 Nov 2026 13:11:06 +0000
Message-ID: <589502.c6949004423@nixpkgs.nixlore.dev>
In-Reply-To: <589502@nixpkgs.nixlore.dev>
References: <589502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589502#issuecomment-6949004423
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 589502`
Commit: [`759fe82aef1ce4733d46e55b9d1e28d7aaf0c102`](https://github.com/NixOS/nixpkgs/commit/759fe82aef1ce4733d46e55b9d1e28d7aaf0c102) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/759fe82aef1ce4733d46e55b9d1e28d7aaf0c102..pull/589502/head))
Merge: [`a8b52a776304370de4020452d9c1fb60df67d444`](https://github.com/NixOS/nixpkgs/commit/a8b52a776304370de4020452d9c1fb60df67d444)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/44087269627/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 package built:

- reindeer

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- reindeer

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- reindeer
