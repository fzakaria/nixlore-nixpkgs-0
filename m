From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: fix build with sys libs
Date: Sun, 08 Nov 2026 01:59:16 +0000
Message-ID: <584667.c6715907704@nixpkgs.nixlore.dev>
In-Reply-To: <584667@nixpkgs.nixlore.dev>
References: <584667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584667#issuecomment-6715907704
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584667 --package codex --tests`
Commit: `16b463698a5b9f20881b6c5f1150ce37e2456db9`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- codex.tests.app-server-daemon
- codex.tests.voice-runtime

  :white_check_mark: 1 package built:

- codex

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- codex.tests.app-server-daemon

  :white_check_mark: 1 test built:

- codex.tests.voice-runtime

  :white_check_mark: 1 package built:

- codex
