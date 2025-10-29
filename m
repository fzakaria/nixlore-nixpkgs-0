From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: Add "nlsSupport" option
Date: Wed, 29 Oct 2025 15:45:33 +0000
Message-ID: <435712.c3462369607@nixpkgs.nixlore.dev>
In-Reply-To: <435712@nixpkgs.nixlore.dev>
References: <435712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435712#issuecomment-3462369607
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can, but every package and every build system do it differently, so the next person will have to investigate upstream build system, just like I did. That is the spirit of Free Software, as I see it, -- share knowledge and solutions, so others won't have to re-invent it.

I'd ask the opposite question -- what are downsides?

UPD: I don't think it is too opinionated, since upstream supports it. My idea of opinionated is something like [that](https://packages.debian.org/sid/amd64/dwm/filelist), when Debian package installs build than happens to be the preference of the distribution maintainer.
