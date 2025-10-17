From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Fri, 17 Oct 2025 02:01:23 +0000
Message-ID: <444225.c3413493347@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3413493347
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Opened #452757, but I have not tested it yet.

Thanks for setting that up @GaetanLepage. Maybe we should defer to https://github.com/NixOS/nixpkgs/pull/452337 if you wouldn't mind since @sarahec has already done some useful testing there ( and `python3Packages.narwhals` was another notable failure above https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3395341245 ). 

I should post sqlglot as well because there wouldn't be much other reason I could imagine needing to do https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2438021555 .
