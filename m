From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Tue, 05 Aug 2025 01:43:45 +0000
Message-ID: <430180.rc2252913967@nixpkgs.nixlore.dev>
In-Reply-To: <430180.rc2251093875@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.rc2251093875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2252913967
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undollar/package.nix b/pkgs/by-name/un/undollar/package.nix
> @@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
>    '';
>  
>    meta = {
> -    description = "Eat the dollar sign in the command you just pasted into your terminal";
> +    description = "Eats the dollar sign in the command you just pasted into your terminal";

reverting
