From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdesktopenv: 2.5.1 -> 2.5.3
Date: Tue, 20 Jan 2026 17:46:42 +0000
Message-ID: <481786.c3774172789@nixpkgs.nixlore.dev>
In-Reply-To: <481786@nixpkgs.nixlore.dev>
References: <481786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481786#issuecomment-3774172789
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New `nixpkgs-review`, arch used std c99 so I thought we needed a much older std, but actually gnu17 works just fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481786`
Commit: `e391b9fc0ca72ae0eae76fd711c41d5f90155ba7`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdesktopenv
