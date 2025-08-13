From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Wed, 13 Aug 2025 11:09:42 +0000
Message-ID: <432872.c3183355258@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#issuecomment-3183355258
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Could you please do a rebase to squash [e2bd184](https://github.com/NixOS/nixpkgs/pull/432872/commits/e2bd1848849fe0f0a68915cbfcb840c7361c0315) into [f3e1e8d](https://github.com/NixOS/nixpkgs/pull/432872/commits/f3e1e8d084ebb4e20cf9b61fc70ebd45fb651234)?
> > > 
> > > 
> > > Yes, but it doesn't make much sense.
> > 
> > 
> > Why not? The suggestion I made was to a file added in a previous commit.
> 
> Currently, pymp4 is unavailable, and we still need to make changes. Won't we need to rebase again? Wouldn't it be better to organize the commits after we can run it?

That's up to you.  Although I do think rebasing it right now is better since the commit message is very generic, and it's harder to track which commit did what once commits get built up.
