From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Sun, 03 May 2026 19:25:13 +0000
Message-ID: <482329.rc3178637541@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc3178529869@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc3178529869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3178637541
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -534,6 +545,11 @@ in
>            recommendedProxySettings = true;
>          };
>  
> +        locations."/static/admin" = {

Done.
