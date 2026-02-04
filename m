From: "Sir-Walrus" <Sir-Walrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Wed, 04 Feb 2026 21:43:04 +0000
Message-ID: <444543.c3849894535@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3849894535
X-GitHub-Login: Sir-Walrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timeline for getting rid of those empty PE files and loading unixlibs directly is today, @yshui. https://gitlab.winehq.org/wine/wine/-/commit/f180045107a53e22073f961646888ee557ac5fac https://gitlab.winehq.org/wine/wine/-/commit/a429176c3264d0c779881faa570fb4c90461b1de
