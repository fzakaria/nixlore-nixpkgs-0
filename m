From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taktuk: 3.7.7 -> 3.7.8
Date: Wed, 29 Oct 2025 06:53:39 +0000
Message-ID: <445251.rc2471916171@nixpkgs.nixlore.dev>
In-Reply-To: <445251.rc2470794163@nixpkgs.nixlore.dev>
References: <445251@nixpkgs.nixlore.dev> <445251.rc2470794163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445251#discussion_r2471916171
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taktuk/package.nix b/pkgs/by-name/ta/taktuk/package.nix
> @@ -22,8 +22,8 @@ stdenv.mkDerivation {
>      domain = "gitlab.inria.fr";
>      owner = "taktuk";
>      repo = "taktuk";
> -    rev = "dcd763e389a414f540b43674cbc63752176f1ce3"; # does not tag releases
> -    hash = "sha256-CerOBn1VDiKFLaW2WXv6wLxfcqy1H3dlF70lrequbog=";
> +    rev = "e7126aeaa310d89c05dbe0629be422ee3eeb1c76"; # does not tag releases

Yes, we asked for it! I'm going to update the PR
