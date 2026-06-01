From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lean4: update leanPackages and lean4 4.29.0/1 -> 4.30.0
Date: Mon, 01 Jun 2026 14:59:49 +0000
Message-ID: <526718.c4593810170@nixpkgs.nixlore.dev>
In-Reply-To: <526718@nixpkgs.nixlore.dev>
References: <526718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526718#issuecomment-4593810170
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jthulhu 

> Wouldn't it make sense to move `leangz` to its own package?

Yes and I should have asked, but forgot... I'll do it as part of this PR in a separate commit.

> About you becoming a maintainer, you are very welcome.

Great, I'll add myself to `meta.maintainers`.

> I usually update Lean in nixpkgs within a couple hours if the update is straightforward, and otherwise a couple of days. If you do the same (as apparently you are doing), there is a risk of wasting either my or your time in doing the same work over and over again.

I was worried about this too as it has taken me a few days to get this from "working" to "PR ready". Hopefully I did not waste your time, and if I did I'm sorry!

> Hence, I propose that we setup a messaging group for Lean maintainers, so that we can coordinate our effort. Currently, when we need to discuss, we do so using Matrix. Would it be possible for you to join there?

Yes I can join the discussion on Matrix. You can also find me on Lean zulip, where I also [post updates about this](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/nixpkgs.3A.20bumping.20lean.20packages.20from.204.2E29.2E0.20to.204.2E30.2E0/with/599163486)

If you need to contact me privately you will find my email from the maintainers-list.nix.
