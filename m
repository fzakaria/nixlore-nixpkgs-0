From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git.lix: 2.95.0-pre-20260103 -> 2.96.0-pre-20260317
Date: Wed, 18 Mar 2026 12:12:01 +0000
Message-ID: <498762.rc2953023396@nixpkgs.nixlore.dev>
In-Reply-To: <498762.patch.97031ddcc55f@nixpkgs.nixlore.dev>
References: <498762@nixpkgs.nixlore.dev> <498762.patch.97031ddcc55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498762#discussion_r2953023396
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -245,7 +240,7 @@ lib.makeExtensible (
>            owner = "lix-project";
>            repo = "lix";
>            rev = version;
> -          hash = "sha256-X6X3NhgLnpkgWUbLs0nLjusNx/el3L1EkVm6OHqY2z8=";
> +          hash = "sha256-X6X3NhgLnpkgWUbLs0nLjusNx/el3L1EkVm6OHqY2zb=";

Did you mean to change the 2.94 hash?
