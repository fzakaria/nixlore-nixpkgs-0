From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove aidalgol
Date: Sat, 04 Oct 2025 02:11:30 +0000
Message-ID: <448386.rc2403666443@nixpkgs.nixlore.dev>
In-Reply-To: <448386.rc2403634192@nixpkgs.nixlore.dev>
References: <448386@nixpkgs.nixlore.dev> <448386.rc2403634192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448386#discussion_r2403666443
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/peroxide.nix b/nixos/tests/peroxide.nix
> @@ -1,7 +1,7 @@
>  { pkgs, lib, ... }:
>  {
>    name = "peroxide";
> -  meta.maintainers = with lib.maintainers; [ aidalgol ];
> +  meta.maintainers = with lib.maintainers; [ aanderse ];

sorry, i don't use that software anymore! seems like i should remove myself as well...
