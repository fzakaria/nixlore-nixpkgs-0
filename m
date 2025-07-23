From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miracle-wm: 0.5.2-unstable-2025-07-06 -> 0.6.2
Date: Wed, 23 Jul 2025 21:49:21 +0000
Message-ID: <427580.c3110369627@nixpkgs.nixlore.dev>
In-Reply-To: <427580@nixpkgs.nixlore.dev>
References: <427580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427580#issuecomment-3110369627
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427580`
Commit: `35e86b443f2fc91d99b5c8ec26891ebaed0f2313`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miracle-wm

---

`.passthru.tests` passes, should be fine like this. I'll give aarch64-linux CI a chance to try and run it though.
