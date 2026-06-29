From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: migrate to pcre2
Date: Mon, 29 Jun 2026 06:28:11 +0000
Message-ID: <532594.rc3489704002@nixpkgs.nixlore.dev>
In-Reply-To: <532594.patch.243cc645a24a@nixpkgs.nixlore.dev>
References: <532594@nixpkgs.nixlore.dev> <532594.patch.243cc645a24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532594#discussion_r3489704002
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiscamera/package.nix b/pkgs/by-name/ti/tiscamera/package.nix
> @@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libuuid
>      libzip
>      orc
> -    pcre
> +    pcre2

```suggestion
```
