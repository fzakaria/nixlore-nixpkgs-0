From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] superTuxKart: 1.4 -> 1.5
Date: Mon, 27 Oct 2025 21:12:27 +0000
Message-ID: <455861.rc2467101597@nixpkgs.nixlore.dev>
In-Reply-To: <455861.rc2466899884@nixpkgs.nixlore.dev>
References: <455861@nixpkgs.nixlore.dev> <455861.rc2466899884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455861#discussion_r2467101597
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superTuxKart/package.nix b/pkgs/by-name/su/superTuxKart/package.nix
> @@ -162,17 +147,19 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = {
> -    description = "Free 3D kart racing game";
> +    description = "3D open-source arcade racer";
>      mainProgram = "supertuxkart";
>      longDescription = ''

I've copied it from the official website in the Discover tab.
I'll add a commit message to the source.
