From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Sun, 12 Apr 2026 17:14:37 +0000
Message-ID: <444137.rc3069824519@nixpkgs.nixlore.dev>
In-Reply-To: <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r3069824519
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -257,6 +257,8 @@
>    ./programs/lazygit.nix
>    ./programs/less.nix
>    ./programs/liboping.nix
> +  ./programs/librepods.nix
> +  ./programs/light.nix

I think this line shouldn't be here
