From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.15 -> 0.1.18
Date: Tue, 10 Feb 2026 15:03:29 +0000
Message-ID: <489103.rc2788498851@nixpkgs.nixlore.dev>
In-Reply-To: <489103.patch.cbb185a560c6@nixpkgs.nixlore.dev>
References: <489103@nixpkgs.nixlore.dev> <489103.patch.cbb185a560c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489103#discussion_r2788498851
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -11,16 +11,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "rumdl";
> -  version = "0.1.15";
> +  version = "0.1.16";

0.1.17 is now available: https://github.com/rvben/rumdl/releases/tag/v0.1.17
