From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sun, 08 Nov 2026 10:30:26 +0000
Message-ID: <581542.r5817533935@nixpkgs.nixlore.dev>
In-Reply-To: <581542@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#pullrequestreview-5817533935
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't have much to add to what has already been said. I don't see any major discrepancies between this and the Nix policy, and we can still converge them from either end if they do cause confusion later on. Ultimately, our goal should be to discourage offloading all comprehension work of a change onto the reviewers, and requiring contributors to describe changes in their own words is, I believe, a reasonable step towards this. Introducing an `AGENTS.md` as suggested by others clearly goes against this, and I continue to strongly oppose adding such a file to nixpkgs.

As a side note, our moderation has shown the necessary nuance for such a non-LLM-prose policy on Discourse before, and we should hold our contributors to that same standard. I don't want to see committers closing PRs, or even derail their discussion, just because they included one em dash or the "it's not X, it's Y" construct that they might very well have picked up by accident from all the LLM prose they are forced to consume on the web nowadays. You (involuntarily) learn a language from the media you consume. For a while, much of my own English prose style came from Tolkien, to the dismay of my English teacher. That's something you can steer against after being aware of the fact, but it needs to be pointed out benevolently, possibly by reaching out in private to the author in question.

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
