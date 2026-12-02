From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] nixos/tests/acl: fix postPatch failure
Date: Wed, 02 Dec 2026 17:15:26 +0000
Message-ID: <588700.r6155653287@nixpkgs.nixlore.dev>
In-Reply-To: <588700@nixpkgs.nixlore.dev>
References: <588700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588700#pullrequestreview-6155653287
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588700 --package nixosTests.acl`
Commit: `6102899cc28822bbdb44369954754447ac846f2b`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.acl

---

Hydra confirms still does currently fail on 26.05: https://hydra.nixos.org/build/355847537

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
