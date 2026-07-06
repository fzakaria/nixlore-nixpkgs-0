From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: 0.31.0 -> 0.33.1
Date: Mon, 06 Jul 2026 00:51:20 +0000
Message-ID: <508193.rc3525961169@nixpkgs.nixlore.dev>
In-Reply-To: <508193.patch.88667bcc2e0e@nixpkgs.nixlore.dev>
References: <508193@nixpkgs.nixlore.dev> <508193.patch.88667bcc2e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508193#discussion_r3525961169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -11,19 +11,16 @@
>  
>  buildGoModule (finalAttrs: {
>    pname = "resticprofile";
> -  version = "0.31.0";
> +  version = "0.33.0";

```suggestion
  version = "0.33.1";
```
