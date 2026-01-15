From: "leonklingele" <leonklingele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 20250505 -> 20251120
Date: Thu, 15 Jan 2026 20:15:00 +0000
Message-ID: <466658.rc2695814163@nixpkgs.nixlore.dev>
In-Reply-To: <466658.patch.61adaf24047c@nixpkgs.nixlore.dev>
References: <466658@nixpkgs.nixlore.dev> <466658.patch.61adaf24047c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466658#discussion_r2695814163
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/iana-etc/package.nix b/pkgs/by-name/ia/iana-etc/package.nix
> @@ -7,11 +7,11 @@
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "iana-etc";
> -  version = "20250505";
> +  version = "20251120";

We now have [`20251215`](https://github.com/Mic92/iana-etc/releases/tag/20251215)
