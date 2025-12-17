From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tree-sitter-grammars: Start specifying maintainers?
Date: Wed, 17 Dec 2025 23:02:53 +0000
Message-ID: <471795.c3667527814@nixpkgs.nixlore.dev>
In-Reply-To: <471795@nixpkgs.nixlore.dev>
References: <471795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471795#issuecomment-3667527814
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for maintaining that grammar.

What do you mean by 

> which does mean having broken grammars and reverts

? 

building the grammars look quite easy. It's matching a grammar with the queries that is a pain. Anyone able to have treesitter working  in their editor for more than a month is a genius in my book :D 
I am not a proponent of "maintainers" in general (apart for critical packages like ssh) but anyone is free to volunteer (and that's better ofc). 
I would rather see more tests like https://github.com/NixOS/nixpkgs/pull/391520, and at the editor level ("I had a dream" ).
