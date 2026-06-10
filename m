From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] forgejo: 15.0.2 -> 15.0.3
Date: Wed, 10 Jun 2026 11:54:43 +0000
Message-ID: <530315.r4467487905@nixpkgs.nixlore.dev>
In-Reply-To: <530315@nixpkgs.nixlore.dev>
References: <530315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530315#pullrequestreview-4467487905
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Evaluates to the same store path as on unstable.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530315 --additional-package forgejo.tests --additional-package forgejo-lts.tests`
Commit: `5337f4162f1aaa158b856dcb9b1421be3924d8cf`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- forgejo (forgejo-lts)
- forgejo.tests.mysql (forgejo-lts.tests.mysql)
- forgejo.tests.postgres (forgejo-lts.tests.postgres)
- forgejo.tests.sqlite3 (forgejo-lts.tests.sqlite3)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
