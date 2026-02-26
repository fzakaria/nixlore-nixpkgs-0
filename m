From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psycopg: skip failing test
Date: Thu, 26 Feb 2026 23:57:00 +0000
Message-ID: <494510.c3969927770@nixpkgs.nixlore.dev>
In-Reply-To: <494510@nixpkgs.nixlore.dev>
References: <494510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494510#issuecomment-3969927770
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Bisected to [5a3164e](https://github.com/NixOS/nixpkgs/commit/5a3164e9cd249c2fcebb599af8c39d514238c933)
> 
> This one is a downgrade?

Most likely the upgrade that didn't happen before.
