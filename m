From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.stanza: backport security fixes from 1.14.0
Date: Thu, 23 Jul 2026 21:47:27 +0000
Message-ID: <543283.r4768460077@nixpkgs.nixlore.dev>
In-Reply-To: <543283@nixpkgs.nixlore.dev>
References: <543283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543283#pullrequestreview-4768460077
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes seems fine, verified the patches against upstream.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543283`
Commit: `8d1d1f81a4106b558611c1231496e9516a64afba`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- libretranslate (python313Packages.libretranslate)
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.stanza
- python313Packages.translatehtml
- python314Packages.stanza

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
