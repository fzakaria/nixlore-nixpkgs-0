From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] descent3-unwrapped: 1.5.0-beta-unstable-2026-01-21 -> 1.5.0-beta-unstable-2026-09-16
Date: Thu, 17 Sep 2026 15:17:51 +0000
Message-ID: <564178.r5237813041@nixpkgs.nixlore.dev>
In-Reply-To: <564178@nixpkgs.nixlore.dev>
References: <564178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564178#pullrequestreview-5237813041
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@NixOS/nixpkgs-merge-bot merge

I tested this pull request on NixOS. Everything seemed to work fine.

## Reviewed points

- I was able to start a single player game on the Pilot Training mission.
- I was able to beat Descent 3: Retribution level 5 in single player.
- I was able to start a multiplayer player game on the Fury mission.
- The `descent3` package works fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564178 --tests`
Commit: `630ddb5c68f1c7f54d9068f06db37ce2c453ebae`

---
### `x86_64-linux`

  ✅ 1 test built:

- descent3-unwrapped.tests.licenseInfoIsUpToDate

  ✅ 2 packages built:

- descent3-unwrapped
- descent3

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
