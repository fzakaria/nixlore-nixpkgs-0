From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] python3Packages.py-netgear-plus: 0.4.7 -> 0.6.4
Date: Mon, 27 Apr 2026 09:57:05 +0000
Message-ID: <511196.rc3146395526@nixpkgs.nixlore.dev>
In-Reply-To: <511196.patch.894ee5a4f90b@nixpkgs.nixlore.dev>
References: <511196@nixpkgs.nixlore.dev> <511196.patch.894ee5a4f90b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511196#discussion_r3146395526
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

0.6.3 has been released
