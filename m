From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: 3.34.3 -> 3.35.3
Date: Thu, 07 May 2026 09:16:26 +0000
Message-ID: <512968.rc3200273277@nixpkgs.nixlore.dev>
In-Reply-To: <512968.patch.26f8cfc17b09@nixpkgs.nixlore.dev>
References: <512968@nixpkgs.nixlore.dev> <512968.patch.26f8cfc17b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512968#discussion_r3200273277
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -8,11 +8,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "quarkus-cli";
> -  version = "3.34.3";
> +  version = "3.35.1";

```suggestion
  version = "3.35.2";
```
