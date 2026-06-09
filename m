From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: remove euxane from maintainers
Date: Tue, 09 Jun 2026 07:03:18 +0000
Message-ID: <529771.rc3378552197@nixpkgs.nixlore.dev>
In-Reply-To: <529771.rc3378072471@nixpkgs.nixlore.dev>
References: <529771@nixpkgs.nixlore.dev> <529771.rc3378072471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529771#discussion_r3378552197
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -146,5 +146,5 @@ in
>      };
>    };
>  
> -  meta.maintainers = with lib.maintainers; [ euxane ];
> +  meta.maintainers = with lib.maintainers; [ ];

Thanks, I've added you as maintainer for the module.
