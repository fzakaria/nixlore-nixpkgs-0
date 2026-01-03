From: "zivarah" <zivarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add rust opt-in
Date: Sat, 03 Jan 2026 03:49:23 +0000
Message-ID: <476300.c3706665225@nixpkgs.nixlore.dev>
In-Reply-To: <476300@nixpkgs.nixlore.dev>
References: <476300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476300#issuecomment-3706665225
X-GitHub-Login: zivarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm game to do what mercurial does and turn it on in Linux:
> 
> https://github.com/NixOS/nixpkgs/blob/9cd416888892290afba1e79b00e6a386698dae66/pkgs/by-name/me/mercurial/package.nix#L10
> 
> But we should merge this first, _and_ there's likely some odd bootstrap stuff that would be needed for that on-by-default.

I would definitely be okay enabling it by default on linux this way. Out of curiosity, what bootstrapping issues are you envisioning here?
