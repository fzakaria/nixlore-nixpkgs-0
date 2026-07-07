From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrangler: reduce output size
Date: Tue, 07 Jul 2026 08:25:13 +0000
Message-ID: <539141.c4901690735@nixpkgs.nixlore.dev>
In-Reply-To: <539141@nixpkgs.nixlore.dev>
References: <539141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539141#issuecomment-4901690735
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The difference is around 1.8 GB.
> 
> 
> 
> I'm asking if this has changed any dependencies that also got smaller, not just the main package. I presume it hasn't changed?

`wrangler` is a leaf package with no dependents.
