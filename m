From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sideband: 1.9.7 -> 2.0.0
Date: Wed, 22 Jul 2026 19:36:17 +0000
Message-ID: <541195.rc3633246457@nixpkgs.nixlore.dev>
In-Reply-To: <541195.rc3633242572@nixpkgs.nixlore.dev>
References: <541195@nixpkgs.nixlore.dev> <541195.rc3633242572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541195#discussion_r3633246457
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
> @@ -1,21 +1,21 @@
>  {
>    lib,
> -  python3Packages,
> +  python313Packages,

Doing it now, no problem for removing it, it's good to have feedback :)
