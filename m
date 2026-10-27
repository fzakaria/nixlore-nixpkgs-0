From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 16.0.6 -> 17.0.1, forgejo-lts: 15.0.10 -> 15.0.11
Date: Tue, 27 Oct 2026 02:44:25 +0000
Message-ID: <574538.c6432451702@nixpkgs.nixlore.dev>
In-Reply-To: <574538@nixpkgs.nixlore.dev>
References: <574538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574538#issuecomment-6432451702
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574538 --additional-package forgejo.tests --additional-package forgejo-lts.tests`
Commit: `3e91c285f22c714bf2d8ab72219832e4d6bedb53`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 6 tests built:

- forgejo.tests.postgres
- forgejo.tests.sqlite3
- forgejo-lts.tests.mysql
- forgejo-lts.tests.sqlite3
- forgejo-lts.tests.postgres
- forgejo.tests.mysql

  ✅ 3 packages built:

- forgejo
- forgejo-lts
- nixpkgs-manual
