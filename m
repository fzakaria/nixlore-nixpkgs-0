From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Mon, 15 Jun 2026 17:30:03 +0000
Message-ID: <491229.rc3415345068@nixpkgs.nixlore.dev>
In-Reply-To: <491229.rc3415289473@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev> <491229.rc3415289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#discussion_r3415345068
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -1,7 +1,8 @@
>  {
> -  buildGoModule,
> +  buildGo125Module,

iirc I had issue in the past when making it, but I don't really remember it now honestly.
I will give you a confirmation later
