From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Fri, 12 Jun 2026 17:03:56 +0000
Message-ID: <531031.r4487640854@nixpkgs.nixlore.dev>
In-Reply-To: <531031@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#pullrequestreview-4487640854
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Previous PR #531021 closed because of Merge commits issues.

You don't need to close PRs with messed-up git history. You can just cleanup (or even restart from scratch) your git history, and then [force-push](https://git-scm.com/docs/git-push#Documentation/git-push.txt---force-with-lease) to the PR's remote branch.

EDIT: or maybe you meant GitHub auto-closed the old PR because you accidentally pushed a branch with zero-commits different to master?
