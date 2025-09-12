From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add `mikatammi` AND add mikatammi as a maintainer to botan-bindings and botan-low
Date: Fri, 12 Sep 2025 14:08:59 +0000
Message-ID: <442357.c3285444275@nixpkgs.nixlore.dev>
In-Reply-To: <442357@nixpkgs.nixlore.dev>
References: <442357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442357#issuecomment-3285444275
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add yourself to the maintainer list *in the same PR* where you are adding yourself as a maintainer of a package. It should be a separate *commit*, though.

This is because we'd like to avoid stale maintainer entries that don't have a package using them.
