From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Tue, 05 Aug 2025 23:07:57 +0000
Message-ID: <430180.rc2255508999@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2255508999
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
> @@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    meta = {
> -    description = "Composing and deciphering C (or C++) declarations or casts, aka ''gibberish.''";
> +    description = "Composing and deciphering C (or C++) declarations or casts, aka 'gibberish'";

oh here is one of my packages :o
