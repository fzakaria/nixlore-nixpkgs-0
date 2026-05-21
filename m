From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 7.1.24 -> 7.1.25
Date: Thu, 21 May 2026 19:51:43 +0000
Message-ID: <522721.c4512241818@nixpkgs.nixlore.dev>
In-Reply-To: <522721@nixpkgs.nixlore.dev>
References: <522721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522721#issuecomment-4512241818
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just need to run the `updateScript` provided by the derivation itself. `nix-update` accepts an argument to do this `-u` that will respect it instead of doing it the default way.
> 
> > -u, --use-update-script
> > Use passthru.updateScript instead if possible
> 
> `nix-update --commit -u $1` is a alias i use that respects this.

I appreciate the help.
Man, every edge of Nix / Nixpkgs is sharp and difficult to discover. Such a frustrating experience every time I dip my toe in.

> Please squash your commits.

Done.
