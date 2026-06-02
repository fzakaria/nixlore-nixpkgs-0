From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 02 Jun 2026 17:59:43 +0000
Message-ID: <446307.c4605555920@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4605555920
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @TornaxO7 Can we backport this to 26.05 too? I will add an nixpkgs-review once it's done. ^^
>
> ~Eh, I'm unsure what you mean by that 😅 what I can do, is to rebase it to master again. I just arrived at home, so let me quickly do that. <.<~
>
> nvm, I think you mean that if we could get the updated module to `26.05`... _*facepalm*_ sure, why not I think (but I don't know how to do that 👀 )

You can do that by adding the backport release-26.05 label to this pr. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
