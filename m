From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: fix static file responses with Starlette 1.0
Date: Sun, 13 Sep 2026 14:16:02 +0000
Message-ID: <560670.c5653813271@nixpkgs.nixlore.dev>
In-Reply-To: <560670@nixpkgs.nixlore.dev>
References: <560670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560670#issuecomment-5653813271
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560670`
Commit: `cb8c4ea05f77560c7e4e9ad44273a4e7b099668b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- spoolman

I wasn't able to build this PR.
Since you are backporting a fix from 0.24: how about we version bump Spoolman instead?
