From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 3.3.5 -> 3.4.7
Date: Wed, 22 Apr 2026 20:06:45 +0000
Message-ID: <502834.rc3126614840@nixpkgs.nixlore.dev>
In-Reply-To: <502834.patch.f4379328aa52@nixpkgs.nixlore.dev>
References: <502834@nixpkgs.nixlore.dev> <502834.patch.f4379328aa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502834#discussion_r3126614840
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
> @@ -13,13 +13,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "openexr";
> -  version = "3.3.8";

```suggestion
  version = "3.4.10";
```
