From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] forgejo: 16.0.4 -> 16.0.5; forgejo-lts: 15.0.8 -> 15.0.9
Date: Thu, 17 Sep 2026 17:31:52 +0000
Message-ID: <564290.c5718616557@nixpkgs.nixlore.dev>
In-Reply-To: <564290@nixpkgs.nixlore.dev>
References: <564290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564290#issuecomment-5718616557
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564290 --additional-package forgejo.tests --additional-package forgejo-lts.tests`
Commit: `31520976171f9b4a70fdd78a99d6ef5269384133`

---
### `x86_64-linux`

  ✅ 6 tests built:

- forgejo-lts.tests.postgres
- forgejo.tests.sqlite3
- forgejo.tests.postgres
- forgejo.tests.mysql
- forgejo-lts.tests.mysql
- forgejo-lts.tests.sqlite3

  ✅ 2 packages built:

- forgejo
- forgejo-lts

---
### `aarch64-linux`

  ✅ 6 tests built:

- forgejo.tests.sqlite3
- forgejo-lts.tests.sqlite3
- forgejo-lts.tests.mysql
- forgejo-lts.tests.postgres
- forgejo.tests.postgres
- forgejo.tests.mysql

  ✅ 2 packages built:

- forgejo
- forgejo-lts
