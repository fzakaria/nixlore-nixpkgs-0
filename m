From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.6.4 -> 26.7.0
Date: Tue, 14 Jul 2026 20:37:48 +0000
Message-ID: <540099.c4973767240@nixpkgs.nixlore.dev>
In-Reply-To: <540099@nixpkgs.nixlore.dev>
References: <540099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540099#issuecomment-4973767240
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please make a PR applying appropriate patches to 26.05.
> 
> We cannot do this due to the missing source, see #328977. We could mark as vulnerable on stable, but I think for this package it would be much me sensible to just update it on stable too.

Yes, and it's pretty much safe to do so since: https://www.keycloak.org/2024/10/release-updates
