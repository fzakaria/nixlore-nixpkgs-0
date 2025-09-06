From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Sat, 06 Sep 2025 09:35:04 +0000
Message-ID: <439255.r3191950019@nixpkgs.nixlore.dev>
In-Reply-To: <439255@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#pullrequestreview-3191950019
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree that the way `ci/eval` and the various release top-level derivation entry points fit together is pretty awkward. Fixing that or even trying to find a direction to resolve that awkwardness doesn't fit with this scope of this PR.

So, I support merging this only minor tweaks and continuing to evolve the interface in refactor PRs.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
