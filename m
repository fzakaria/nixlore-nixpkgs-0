From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] krunkit: install missing firmware; krunkit: add boot regression test; podman-desktop: add krunkit to closure on darwin
Date: Fri, 03 Jul 2026 02:48:16 +0000
Message-ID: <537683.c4872142086@nixpkgs.nixlore.dev>
In-Reply-To: <537683@nixpkgs.nixlore.dev>
References: <537683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537683#issuecomment-4872142086
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537683 --package krunkit.passthru.tests`
Commit: `2701da8aeee48de6387d9a45b25fcf296297378f`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- krunkit.passthru.tests.boot

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- krunkit.passthru.tests.boot

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- krunkit.passthru.tests.boot
