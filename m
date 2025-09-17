From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tea: 0.10.1 -> 0.11.0
Date: Wed, 17 Sep 2025 13:59:14 +0000
Message-ID: <443069.rc2355628976@nixpkgs.nixlore.dev>
In-Reply-To: <443069.rc2347959136@nixpkgs.nixlore.dev>
References: <443069@nixpkgs.nixlore.dev> <443069.rc2347959136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443069#discussion_r2355628976
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
> @@ -7,17 +7,17 @@
>  
>  buildGoModule rec {
>    pname = "tea";
> -  version = "0.10.1";
> +  version = "0.11.0";

Thanks for catching that @Mic92 I have added that now :)
