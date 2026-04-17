From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-lts: 11.0.12 -> 15.0.0, forgejo: 14.0.4 -> 15.0.0
Date: Fri, 17 Apr 2026 13:09:30 +0000
Message-ID: <510639.c4268243629@nixpkgs.nixlore.dev>
In-Reply-To: <510639@nixpkgs.nixlore.dev>
References: <510639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510639#issuecomment-4268243629
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510639 --additional-package forgejo.tests --additional-package forgejo-lts.tests`
Commit: `0fc5f863980e0d6f3728917970035aaa805ad241`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- forgejo (forgejo-lts)
- forgejo.data (forgejo-lts.data)
- forgejo.tests.mysql (forgejo-lts.tests.mysql)
- forgejo.tests.postgres (forgejo-lts.tests.postgres)
- forgejo.tests.sqlite3 (forgejo-lts.tests.sqlite3)
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- forgejo (forgejo-lts)
- forgejo.data (forgejo-lts.data)
- forgejo.tests.mysql (forgejo-lts.tests.mysql)
- forgejo.tests.postgres (forgejo-lts.tests.postgres)
- forgejo.tests.sqlite3 (forgejo-lts.tests.sqlite3)
- nixpkgs-manual
