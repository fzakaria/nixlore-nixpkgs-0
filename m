From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samrewritten: 1.4.0 -> 1.4.2
Date: Fri, 05 Jun 2026 22:19:33 +0000
Message-ID: <528113.rc3365682741@nixpkgs.nixlore.dev>
In-Reply-To: <528113.patch.e082e86aaa1f@nixpkgs.nixlore.dev>
References: <528113@nixpkgs.nixlore.dev> <528113.patch.e082e86aaa1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528113#discussion_r3365682741
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
> @@ -15,16 +15,16 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "samrewritten";
> -  version = "1.4.0";
> +  version = "1.4.1";

```suggestion
  version = "1.4.2";
```
