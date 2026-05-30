From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterleaks: 1.3.0 -> 1.3.1
Date: Sat, 30 May 2026 14:45:23 +0000
Message-ID: <525830.r4395520667@nixpkgs.nixlore.dev>
In-Reply-To: <525830@nixpkgs.nixlore.dev>
References: <525830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525830#pullrequestreview-4395520667
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The build still succeeds, even with upstream issue `https://github.com/betterleaks/betterleaks/issues/148`.
(This package checks the execution via `versionCheckHook`.)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525830`
Commit: `a0f503ead50c91c27893d47662165fd35b2e3be2`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- betterleaks

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- betterleaks

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- betterleaks

Reviewed-by: kachick <kachick@users.noreply.github.com>
