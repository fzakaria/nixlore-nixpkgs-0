From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motioneye: 0.43.1 -> 0.44.0
Date: Thu, 25 Jun 2026 18:28:45 +0000
Message-ID: <535230.rc3476736670@nixpkgs.nixlore.dev>
In-Reply-To: <535230.rc3473771361@nixpkgs.nixlore.dev>
References: <535230@nixpkgs.nixlore.dev> <535230.rc3473771361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535230#discussion_r3476736670
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
> @@ -20,14 +20,14 @@
>  
>  buildPythonPackage rec {
>    pname = "tornado";
> -  version = "6.5.4";
> +  version = "6.5.7";

idk, but its the only dependency with a specific version
