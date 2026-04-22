From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcvideocacher: 2026.4.4 -> 2026.4.6
Date: Wed, 22 Apr 2026 07:56:56 +0000
Message-ID: <511700.c4294518844@nixpkgs.nixlore.dev>
In-Reply-To: <511700@nixpkgs.nixlore.dev>
References: <511700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511700#issuecomment-4294518844
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm..., alright, lets just wait for the bot to be fixed ^^.
> 
> Also, what normally happens to merge package updates btw? (ie, if I'm the maintainer of a package, is there any way for me to add stuff to the merge queue? Could I just ping `@ NixOS/nixpkgs-merge-bot merge`?) Sorry if this is a common question, I'm new to doing anything with upstream nixpkgs and couldn't find anything relating to it in the docs.

If the autoupdate script works as intended, @r-ryantm will automatically create a PR for it a few minutes to hours after a new release. This PR you can merge with the comment but AFAIK manual PRs need to be reviewed.
