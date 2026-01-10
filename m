From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iterable-io: 1.0.0 -> 1.0.1
Date: Sat, 10 Jan 2026 17:38:41 +0000
Message-ID: <478745.r3647085605@nixpkgs.nixlore.dev>
In-Reply-To: <478745@nixpkgs.nixlore.dev>
References: <478745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478745#pullrequestreview-3647085605
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Failures are unrelated and already occur on master.

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478745`
Commit: `fc48e8729c75217b19dcdf77dde0fe8d16ee8ba7`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python314Packages.magic-wormhole
- python314Packages.magic-wormhole.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man

  :white_check_mark: 8 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.iterable-io
- python313Packages.iterable-io.dist
- python314Packages.iterable-io
- python314Packages.iterable-io.dist

Reviewed-by: mjoerg <mjoerg@users.noreply.github.com>
