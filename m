From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Wed, 17 Sep 2025 12:35:58 +0000
Message-ID: <440410.c3302785257@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3302785257
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The freeze for general breaking changes one month later.
> 
> Two weeks, no?

My bad, I misread "unrestrict breaking changes".

With only 4 weeks to go I seriously question whether there is a good enough chance to even get this PR in in the next haskell-updates cycle.

That being said, this kind of breaking change (dropping ghc minor version) is *probably* not too critical if we do it after the freeze date. But still... why delay it, if there is no need.
