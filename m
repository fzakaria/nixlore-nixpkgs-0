From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] rcu: 4.0.31 -> 4.0.32
Date: Sun, 28 Dec 2025 11:53:20 +0000
Message-ID: <474781.r3614650721@nixpkgs.nixlore.dev>
In-Reply-To: <474781@nixpkgs.nixlore.dev>
References: <474781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474781#pullrequestreview-3614650721
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474781`
Commit: `a0e42c4ef0c048e2d1b78a02b4fbde2e219bd594`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- rcu

---

Launches, LGTM. Backport necessary because AFAICT old sources are only accessible with a special login.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
