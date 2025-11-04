From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-cli: migrate from nodePackages
Date: Tue, 04 Nov 2025 20:16:09 +0000
Message-ID: <457963.c3487859968@nixpkgs.nixlore.dev>
In-Reply-To: <457963@nixpkgs.nixlore.dev>
References: <457963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457963#issuecomment-3487859968
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could maybe be shared in the future, but right now I'm just focused on making sure that things are migrated from nodePackages.

If the focus is just to move things out of nodePackages ASAP, fair enough. Otherwise, I'd personally much prefer integrating them together right away as it does introduce quite a bit of duplicated maintenance burden otherwise.
