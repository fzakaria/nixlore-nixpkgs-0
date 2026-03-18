From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport release-25.11] redmine: 6.1.1 -> 6.1.2
Date: Wed, 18 Mar 2026 15:51:43 +0000
Message-ID: <501056.c4083625831@nixpkgs.nixlore.dev>
In-Reply-To: <501056@nixpkgs.nixlore.dev>
References: <501056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501056#issuecomment-4083625831
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501056 --package redmine --additional-package nixosTests.redmine`
Commit: `205e95f30684ec0885398e06626ad8ac6f7aab48`

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.redmine.mysql
- nixosTests.redmine.pgsql
- nixosTests.redmine.restart
- nixosTests.redmine.sqlite3

  :white_check_mark: 1 package built:

- redmine
