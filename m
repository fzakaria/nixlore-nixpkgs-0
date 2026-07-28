From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Tue, 28 Jul 2026 20:39:32 +0000
Message-ID: <519230.rc3669016017@nixpkgs.nixlore.dev>
In-Reply-To: <519230.rc3665971833@nixpkgs.nixlore.dev>
References: <519230@nixpkgs.nixlore.dev> <519230.rc3665971833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519230#discussion_r3669016017
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
> @@ -14,12 +14,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-lBdL4+skHJ+h1pelQxMomgvT/ogK3ZbGZA0xY73T0io=";
> +    hash = "sha256-3R9Vyb+XGxw+31caI+3s1weqtacsP12sPLmO4jP8YhY=";
>    };
>  
>    # upstream seems in flux for 0.13 release. they seem to want to migrate from

i opened https://github.com/NixOS/nixpkgs/pull/546811
