From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: 0-unstable-2025-10-12 -> 0-unstable-2025-12-05
Date: Sun, 07 Dec 2025 14:00:37 +0000
Message-ID: <468274.rc2596329833@nixpkgs.nixlore.dev>
In-Reply-To: <468274.patch.849ea8d92065@nixpkgs.nixlore.dev>
References: <468274@nixpkgs.nixlore.dev> <468274.patch.849ea8d92065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468274#discussion_r2596329833
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
> @@ -10,13 +10,13 @@
> [...]
> +    version = "0-unstable-2025-12-05";
>  
>      src = fetchFromGitHub {
>        owner = "zedeus";
>        repo = "nitter";
> -      rev = "662ae90e2246c8a01c811f68750b7e5033e0fa69";
> -      hash = "sha256-icjbAG/VkhzgKO2dyJYL/yc1VrVmU25Ymkz/41Ckd3M=";
> +      rev = "17fc2628f91f70b9bfda1915c76e94708a5197bf";

Diff: https://github.com/zedeus/nitter/compare/662ae90e2246c8a01c811f68750b7e5033e0fa69...17fc2628f91f70b9bfda1915c76e94708a5197bf
