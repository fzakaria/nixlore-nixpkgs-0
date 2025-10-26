From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxKernel.kernels.linux_rt_{}: sha256 -> hash
Date: Sun, 26 Oct 2025 17:14:23 +0000
Message-ID: <453871.c3448706667@nixpkgs.nixlore.dev>
In-Reply-To: <453871@nixpkgs.nixlore.dev>
References: <453871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453871#issuecomment-3448706667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generally expect commits to be associated to a GitHub account. We use this in multiple places, for example to judge committer activity before retiring their commit bit (not relevant here, I think), or to judge any community member's activity when considering eligibility to vote in the yearly SC election. So yes, it is important to be able to do that. The noreply email helps this greatly.

This connection is also important for GitHub itself - for example GitHub will consider accounts without commits to the default branch of a repository "first time contributors". Depending on the settings, some workflows will not run automatically in PRs from first time contributors. Again, this might not be relevant for you, because your account might already have a different status.

But it shows that in the majority of cases this is a mistake that happens by accident and users don't actually intend to do it that way. That's why we look for it - and might even check for it in CI in the future.

> especially once I make the move to guix and delete these accounts. (unless the libre kernel is brought back)

Anyway, if you have no intent to vote for the SC election in 2026, then that might not be an issue for you.
