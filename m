From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2026-04-03
Date: Sun, 05 Apr 2026 06:52:44 +0000
Message-ID: <506413.rc3036504460@nixpkgs.nixlore.dev>
In-Reply-To: <506413.rc3036343403@nixpkgs.nixlore.dev>
References: <506413@nixpkgs.nixlore.dev> <506413.rc3036343403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506413#discussion_r3036504460
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -3221,13 +3221,13 @@ final: prev: {
>        knownRockspec =
>          (fetchurl {
>            url = "mirror://luarocks/lualine.nvim-scm-1.rockspec";
> -          sha256 = "01cqa4nvpq0z4230szwbcwqb0kd8cz2dycrd764r0z5c6vivgfzs";
> +          sha256 = "06cm86prf92fiqc30r0lsas70fzp7fli2p758gy5sd133ncqxliz";

https://github.com/lumen-oss/nurr/issues/68

Note: It looks like development of lualine has picked up recently, but they're not publishing releases.
