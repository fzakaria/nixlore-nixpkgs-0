From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Wed, 05 Nov 2025 04:15:11 +0000
Message-ID: <434721.rc2492860777@nixpkgs.nixlore.dev>
In-Reply-To: <434721.rc2490329021@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.rc2490329021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2492860777
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -84,10 +118,10 @@ buildNpmPackage {
>      owner = "cryptpad";
>      repo = "cryptpad";
>      rev = version;
> -    hash = "sha256-NxkVMsfLzdzifdn+f0C6mBJGd1oLwcMTAIXv+gBG7rI=";
> +    hash = "sha256-R8Oonrnb1tqvl1zTkWv5Xv/f8bFtUljD6X/re72IvsU=";

Thanks for the review @eljamm. @martinetd I have time, and I am working on the suggestion at the moment.
Yes, it would be better if we got it merged and iterate on the newer version and the rest of the nuances.
