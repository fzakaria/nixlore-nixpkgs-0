From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysim: unstable-2023-08-13 -> 1.0
Date: Mon, 01 Sep 2025 09:44:36 +0000
Message-ID: <439049.rc2313448737@nixpkgs.nixlore.dev>
In-Reply-To: <439049.rc2313425934@nixpkgs.nixlore.dev>
References: <439049@nixpkgs.nixlore.dev> <439049.rc2313425934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439049#discussion_r2313448737
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -22,7 +22,7 @@
>  
>  buildPythonPackage {
>    pname = "pysim";
> -  version = "unstable-2023-08-13";
> +  version = "1.0";

It is also older than what we have, as that got tagged in 2021.
