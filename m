From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Sun, 29 Nov 2026 18:42:18 +0000
Message-ID: <497957.c7260692201@nixpkgs.nixlore.dev>
In-Reply-To: <497957@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#issuecomment-7260692201
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This wouldn't make sense because `kiabom` depends on `kicost`, which depends on both the `kicost-digikey-api-v3` and `kicost-digikey-api-v4`.
> 
> There's no problem with a PR creating several packages as long as each new package is in its own commit. It's quite common: search the PRs of fabaff, GaetanLepage, dotlambda, etc. to see how we do it.
> 
> You may have worked on different projects with different rules.

To be honest: I'm to bad at git for rewriting my git history every day for more than three commits. That's why I only add one commit to each pr.
