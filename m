From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpipe: 21.4 -> 21.5
Date: Sun, 08 Mar 2026 11:00:19 +0000
Message-ID: <497859.rc2901682490@nixpkgs.nixlore.dev>
In-Reply-To: <497859.patch.06dd7d64caaa@nixpkgs.nixlore.dev>
References: <497859@nixpkgs.nixlore.dev> <497859.patch.06dd7d64caaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497859#discussion_r2901682490
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
> @@ -48,7 +48,7 @@ let
>  in
>  stdenvNoCC.mkDerivation rec {
>    pname = "xpipe";
> -  version = "21.4";
> +  version = "21.5";

Fix commit message to `xpipe: 21.4 -> 21.5`
