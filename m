From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 4.0.8 -> 33.0.2
Date: Tue, 05 May 2026 18:40:03 +0000
Message-ID: <508389.rc3190753207@nixpkgs.nixlore.dev>
In-Reply-To: <508389.patch.5d764796028a@nixpkgs.nixlore.dev>
References: <508389@nixpkgs.nixlore.dev> <508389.patch.5d764796028a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508389#discussion_r3190753207
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
> @@ -23,7 +24,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "nextcloud-client";
> -  version = "4.0.8";
> +  version = "33.0.2";

```suggestion
  version = "33.0.4";
```
