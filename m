From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to remove: Highscore
Date: Sat, 09 May 2026 16:53:49 +0000
Message-ID: <518423.c4413045592@nixpkgs.nixlore.dev>
In-Reply-To: <518423@nixpkgs.nixlore.dev>
References: <518423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518423#issuecomment-4413045592
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since it (mostly) works, I guess we should fix the issues, not dropping it.
> 
> Arguing "don't ship work in progress" doesn't make much sense here since it's shipped through Flatpak anyway

I think the distinction here is its not on flathub, its a standalone flatpak. That would be akin to having a nix flake, not having a standalone nixpkgs package. It will be hard to keep a nixpkgs package up to date for every commit as is.
