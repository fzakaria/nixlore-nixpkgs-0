From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 00:26:18 +0000
Message-ID: <437073.c3424226178@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#issuecomment-3424226178
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I'd like to see here is an example of inline traefik plugin definitions. Since a fetcher was added, it should be relatively simple to bring it in scope and grab plugins that aren't in nixpkgs as an end user, given proper guidance on where to find the relevant values (plugin, owner, version, and how to obtain the proper hash for those who aren't familiar with fetchers)

Working on docs.

Edit: we now have docs for Traefik and the plugins fetcher
