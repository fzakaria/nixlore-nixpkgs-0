From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Sun, 30 Nov 2025 16:35:56 +0000
Message-ID: <461756.rc2574127085@nixpkgs.nixlore.dev>
In-Reply-To: <461756.rc2574123353@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.rc2574123353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2574127085
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nim-unwrapped/package.nix b/pkgs/by-name/ni/nim-unwrapped/package.nix
> @@ -84,7 +84,7 @@ in
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "nim-unwrapped";
> -  version = "2.2.4";
> +  version = "2.2.6";

how do I do it as a seperate commit?
