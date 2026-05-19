From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] python3Packages.py-netgear-plus: 0.4.7 -> 0.6.4
Date: Tue, 19 May 2026 21:23:17 +0000
Message-ID: <511196.rc3269727148@nixpkgs.nixlore.dev>
In-Reply-To: <511196.rc3146395526@nixpkgs.nixlore.dev>
References: <511196@nixpkgs.nixlore.dev> <511196.rc3146395526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511196#discussion_r3269727148
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-netgear-plus/default.nix b/pkgs/development/python-modules/py-netgear-plus/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "py-netgear-plus";
> -  version = "0.4.7";
> +  version = "0.6.1";

resolved in 68cf9f107b4931d9788d3460fe6e5b6ba1e9f282
