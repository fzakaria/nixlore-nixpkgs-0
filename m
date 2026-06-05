From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 16:09:55 +0000
Message-ID: <528448.rc3363883530@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3363737318@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3363737318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3363883530
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -86,6 +86,11 @@
>      "ftp://ftp.funet.fi/pub/mirrors/ftp.gnu.org/gnu/"
>    ];
>  
> +  # GNU Alpha releases
> +  gnuAlpha = [

I've taken a sample. See if they seem adequate, @jian-lin.
