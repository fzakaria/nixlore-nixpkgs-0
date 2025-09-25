From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.8.4 -> 2.9.2
Date: Thu, 25 Sep 2025 07:05:45 +0000
Message-ID: <436159.rc2377971306@nixpkgs.nixlore.dev>
In-Reply-To: <436159.rc2376679328@nixpkgs.nixlore.dev>
References: <436159@nixpkgs.nixlore.dev> <436159.rc2376679328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436159#discussion_r2377971306
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
> @@ -30,13 +31,13 @@
> [...]
>    pname = "pdal";
> -  version = "2.8.4";
> +  version = "2.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "PDAL";
>      repo = "PDAL";
>      rev = finalAttrs.version;

Thanks, done.
