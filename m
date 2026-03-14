From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: 3.0.1 -> 3.1.0
Date: Sat, 14 Mar 2026 10:07:57 +0000
Message-ID: <499363.c4060207278@nixpkgs.nixlore.dev>
In-Reply-To: <499363@nixpkgs.nixlore.dev>
References: <499363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499363#issuecomment-4060207278
X-GitHub-Login: Compile-Time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the `echo` call writing an invalid udev rule.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499363`
Commit: `2983ae6911f80d4802157aaf1b9cfe3dc0d549e3`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- tuxbox
- tuxbox.dist
