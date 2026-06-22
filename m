From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgit: 24.1.5 -> 26.1.038
Date: Mon, 22 Jun 2026 18:57:31 +0000
Message-ID: <533558.rc3454748487@nixpkgs.nixlore.dev>
In-Reply-To: <533558.rc3449605514@nixpkgs.nixlore.dev>
References: <533558@nixpkgs.nixlore.dev> <533558.rc3449605514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533558#discussion_r3454748487
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
> @@ -104,10 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
>        Command line Git is required.
>      '';
>      homepage = "https://www.syntevo.com/smartgit/";

Missed that one. Fixed now, thanks!
