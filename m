From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix-prefetch-{darcs,pijul}: add date to JSON output; nix-prefetch-darcs: fixups
Date: Wed, 26 Nov 2025 04:36:55 +0000
Message-ID: <464945.c3579048441@nixpkgs.nixlore.dev>
In-Reply-To: <464945@nixpkgs.nixlore.dev>
References: <464945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464945#issuecomment-3579048441
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR includes merge remnants, please let me know when ready for review.

It’s ready.

The next grand gesture I want to do is to get the mirroring support like `fetchzip` into the fetchers I care about—Darcs, Pijul, Git—(others could copy later).
