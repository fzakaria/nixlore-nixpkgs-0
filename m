From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: deprecate is* aliases in favor of hostPlatform.is*
Date: Wed, 12 Aug 2026 18:43:30 +0000
Message-ID: <518407.c5271230285@nixpkgs.nixlore.dev>
In-Reply-To: <518407@nixpkgs.nixlore.dev>
References: <518407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518407#issuecomment-5271230285
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try this, so that the work done in #341407, #356363, #386584, #413977, #511765, and many others isn't in vain.

If this PR doesn't backfire on us within a week, we can write the release notes then, since we're still a long way from the release cycle. Otherwise, let's revert the second commit.
