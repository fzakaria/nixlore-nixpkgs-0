From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 02 Jun 2026 18:21:37 +0000
Message-ID: <446307.c4605783669@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4605783669
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I think we have missed the boat for a 26.05 merge.
> 
> As @TornaxO7 says, the rewritten module introduces breaking changes and will require user intervention.
> 
> I feel like backports are more suitable for important security updates for CVEs and smaller incremental changes.
> 
> If we wanted a 26.05 merge, we should have been pushing harder for it the last couple of weeks during its merging window.
> 
> I personally feel we should now have to wait for 26.11. Anyone who is keen for the changes now can just pull from this PR, as many of us are already doing (or unstable if it goes master -> unstable).
> 
> But that is just my honest and humble opinion, and more than happy for others to overrule me.

What are the breaking changes? Normally a backport is also possible for new and updated modules.
