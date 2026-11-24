From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libsepol, libselinux: enable strictDeps, structuredAttrs, fix pkgConfigModules, add testMetaPkgConfig
Date: Tue, 24 Nov 2026 17:54:13 +0000
Message-ID: <591376.c7139871057@nixpkgs.nixlore.dev>
In-Reply-To: <591376@nixpkgs.nixlore.dev>
References: <591376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591376#issuecomment-7139871057
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ah thank you for doing this one - it was on my list - I'm currently trying to get `pkgsStrict.pkgsStructured.guix` fully cached!
> 
> I'm trying to do the same for `qt6.qtbase` fwiw. Most changes required for that have a PR (but there is a Haskell-shaped hole in the coverage). I'll add you as a reviewer for the ones that overlap with `guix`.

Feel free to add me as a reviewer for all of these.

Good idea on qt6. There's a rust/pythoncheck.sh shaped whole for gnome ;)
