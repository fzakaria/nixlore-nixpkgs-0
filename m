From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] weechat: 4.10.1 -> 4.10.2
Date: Sat, 31 Oct 2026 20:11:42 +0000
Message-ID: <581484.c6548557906@nixpkgs.nixlore.dev>
In-Reply-To: <581484@nixpkgs.nixlore.dev>
References: <581484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581484#issuecomment-6548557906
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581484 --tests`
Commit: [`6ea28b4177e24518959085dc957692cb32270b96`](https://github.com/NixOS/nixpkgs/commit/6ea28b4177e24518959085dc957692cb32270b96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ea28b4177e24518959085dc957692cb32270b96..pull/581484/head))
Merge: [`12658fcb83a8829416c525d95492477c0c5ffd03`](https://github.com/NixOS/nixpkgs/commit/12658fcb83a8829416c525d95492477c0c5ffd03)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/41235055127/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-unwrapped
- weechat-matrix-rs

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-unwrapped
- weechat-matrix-rs

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped
