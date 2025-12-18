From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tree-sitter-grammars: Start specifying maintainers?
Date: Thu, 18 Dec 2025 06:20:10 +0000
Message-ID: <471795.c3668581181@nixpkgs.nixlore.dev>
In-Reply-To: <471795@nixpkgs.nixlore.dev>
References: <471795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471795#issuecomment-3668581181
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by
> 
> > which does mean having broken grammars and reverts
> 
> ?
> 
> building the grammars look quite easy.

Basically it seems every Tree-sitter update means broken grammars, from what I've seen. Or at least that was the case at one point. Tests would of course also be great. 

> I am not a proponent of "maintainers" in general (apart for critical packages like ssh) but anyone is free to volunteer (and that's better ofc).

I think the functionality of "maintainers" is less to be responsible for maintaining but to at least have someone to ping for confirmation and testing who uses the program and knows how it should function. That's how it seems to go in nixpkgs from what I've seen, generally.
