From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: 0-unstable-2025-11-15 -> 0-unstable-2026-04-11, disable strictflexarrays1 to fix build
Date: Tue, 14 Apr 2026 12:25:55 +0000
Message-ID: <509090.r4105837055@nixpkgs.nixlore.dev>
In-Reply-To: <509090@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090#pullrequestreview-4105837055
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509090`
Commit: `b2546c2c8f909e21ce00d40139fa15b6306fbfa1`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- nixpkgs-manual
- open-watcom-v2
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- open-watcom-v2-unwrapped

---

`.passthru.tests` of rebuilt packages passed. I don't particularly care about those Darwin failures, nor do I understand what they're failing on & why.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
