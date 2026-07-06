From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] backintime-common: Add dependency on fuse3
Date: Mon, 06 Jul 2026 09:11:54 +0000
Message-ID: <531961.c4891043933@nixpkgs.nixlore.dev>
In-Reply-To: <531961@nixpkgs.nixlore.dev>
References: <531961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531961#issuecomment-4891043933
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is thee something that needs to be done to get this merged? [#531961 (review)](https://github.com/NixOS/nixpkgs/pull/531961#pullrequestreview-4497904854) appears to be blocking it.
> 
> Yes, I had forgot to cherry pick properly.
> 
> Although I am not sure the `{encfs, gencfs}: drop` [commit](https://github.com/NixOS/nixpkgs/commit/948e656d818f55bae45b818f2d7d19b6a70b26ad) is acceptable for backporting.

Huh, did I do something wrong whilst cherry picking, I thought the bot would remove the review once I had cherry picked the necessary changes.
