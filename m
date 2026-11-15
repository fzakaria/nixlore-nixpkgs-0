From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.17.1 -> 0.18.0
Date: Sun, 15 Nov 2026 21:08:07 +0000
Message-ID: <588026.r5912940719@nixpkgs.nixlore.dev>
In-Reply-To: <588026@nixpkgs.nixlore.dev>
References: <588026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588026#pullrequestreview-5912940719
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. The Darwin failures during test was most likely by the local networking default blockage.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588026`
Commit: `22fde106010236cb270aa08bebee4b68ed72ad07`

---
### `x86_64-linux`

  ✅ 1 package built:

- gitsign

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
