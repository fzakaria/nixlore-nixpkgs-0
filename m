From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tev: 1.29 -> 2.5.2
Date: Fri, 25 Jul 2025 04:47:31 +0000
Message-ID: <428032.rc2230128306@nixpkgs.nixlore.dev>
In-Reply-To: <428032.rc2229869268@nixpkgs.nixlore.dev>
References: <428032@nixpkgs.nixlore.dev> <428032.rc2229869268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428032#discussion_r2230128306
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
> @@ -1,81 +1,92 @@
> [...]
>    pname = "tev";
> -  version = "1.29";
> +  version = "2.3.2";
>  
>    src = fetchFromGitHub {
>      owner = "Tom94";
>      repo = "tev";
>      rev = "v${version}";

Fixed, thank you!
