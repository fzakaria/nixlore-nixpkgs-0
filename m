From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add `mikatammi` AND add mikatammi as a maintainer to botan-bindings and botan-low
Date: Fri, 12 Sep 2025 15:16:59 +0000
Message-ID: <442357.c3285689312@nixpkgs.nixlore.dev>
In-Reply-To: <442357@nixpkgs.nixlore.dev>
References: <442357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442357#issuecomment-3285689312
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder should I also run some of the scripts under `regenerate-hackage-packages.sh`?

Yes, but `--fast` would be enough here, so need to work around with Nix versions.
