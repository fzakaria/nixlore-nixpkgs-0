From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-asyncio_0_21: drop
Date: Mon, 20 Oct 2025 01:47:30 +0000
Message-ID: <453130.c3420233945@nixpkgs.nixlore.dev>
In-Reply-To: <453130@nixpkgs.nixlore.dev>
References: <453130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453130#issuecomment-3420233945
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is missing an entry in `pkgs/top-level/python-aliases.nix`

I'm not in favor of adding that for versioned attributes that nobody should have used to begin with. The reason for removal is entirely obvious in this case.
