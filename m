From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update ghc914 attribute to ghc-9.14.2
Date: Sun, 06 Dec 2026 11:36:54 +0000
Message-ID: <597156.rc4816565011@nixpkgs.nixlore.dev>
In-Reply-To: <597156.rc4816365803@nixpkgs.nixlore.dev>
References: <597156@nixpkgs.nixlore.dev> <597156.rc4816365803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597156#discussion_r4816565011
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -272482,7 +272482,7 @@ self: {
>      }
>    ) { };
>  
> -  ghc-exactprint_1_14_3_0 = callPackage (
> +  ghc-exactprint_1_14_4_0 = callPackage (

https://github.com/NixOS/nixpkgs/pull/598288 should fix this. Sorry for the inconvenience.
