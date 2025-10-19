From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] duckmarines: build from source, add love 11 support, move to by-name, fix license
Date: Sun, 19 Oct 2025 16:52:33 +0000
Message-ID: <447796.rc2443395511@nixpkgs.nixlore.dev>
In-Reply-To: <447796.patch.b6c33091d819@nixpkgs.nixlore.dev>
References: <447796@nixpkgs.nixlore.dev> <447796.patch.b6c33091d819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447796#discussion_r2443395511
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckmarines/love-11-support.patch b/pkgs/by-name/du/duckmarines/love-11-support.patch
> @@ -0,0 +1,842 @@
> [...]
> +Date: Sat, 1 Jun 2019 00:39:11 +0100
> +Subject: [PATCH 1/4] updated setColor and getInfo
> +
> +---
> + conf.lua                           |   2 +-
> + configuration.lua                  |   2 +-
> + main.lua                           |   2 +-
> + menu.lua                           |  10 +++++-----

that's a nice big patch. Any way we can fetch it from github or was it not upstreamed yet ?
