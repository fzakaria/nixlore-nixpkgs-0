From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Mon, 29 Sep 2025 23:19:37 +0000
Message-ID: <444432.c3349363702@nixpkgs.nixlore.dev>
In-Reply-To: <444432@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#issuecomment-3349363702
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be clear @trueNAHO -- I won't merge this PR in the present state, since I don't feel authority over all the areas it touches, and I've been burned merging "safe" PRs in the `nixos/` directory several times before. If you split the PR as asked, it will reduce the scope and I will be able to merge those.

The point isn't to have pure, perfect commits. The point is to be able to merge. Currently this PR has zero people willing to merge it. I'm offering to move that to one, at the cost of splitting the PR.

Also, please honor my requests to revert the documentation and comments. In my view, the comments are more clear the way they were before.
