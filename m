From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] kin-openapi: 0.138.0 -> 0.151.0
Date: Thu, 22 Oct 2026 12:45:58 +0000
Message-ID: <576009.c6341088105@nixpkgs.nixlore.dev>
In-Reply-To: <576009@nixpkgs.nixlore.dev>
References: <576009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576009#issuecomment-6341088105
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What does `version moved forward on master` mean, master is on exactly 0.151.0?
> 
> on master the version whas v0.150.0 and here 0.138.0 so it moved forward ... i'll search for a better text next feel free to sugest :)
> 
> in short that's why chery picking did conflict and i just bumpted it manually ... well git conflicht resolve would have dont the same in any case it can not be 1:1 carried over from master

Oh in this case we normally cherry-pick all the previous commits too. Could be quite some effort though.
