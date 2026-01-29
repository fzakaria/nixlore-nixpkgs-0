From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.6.4 -> 3.6.7
Date: Thu, 29 Jan 2026 03:20:27 +0000
Message-ID: <484940.rc2739697534@nixpkgs.nixlore.dev>
In-Reply-To: <484940.patch.664add046651@nixpkgs.nixlore.dev>
References: <484940@nixpkgs.nixlore.dev> <484940.patch.664add046651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484940#discussion_r2739697534
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
> @@ -8,12 +8,12 @@
>  
>  buildGo124Module (finalAttrs: {
>    pname = "traefik";
> -  version = "3.6.4";
> +  version = "3.6.7";

3.6.4 to 3.6.7 and your commit says 3.3.6 to 3.6.7
