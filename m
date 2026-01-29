From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.6.4 -> 3.6.7
Date: Thu, 29 Jan 2026 03:47:31 +0000
Message-ID: <484940.rc2739797106@nixpkgs.nixlore.dev>
In-Reply-To: <484940.rc2739697534@nixpkgs.nixlore.dev>
References: <484940@nixpkgs.nixlore.dev> <484940.rc2739697534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484940#discussion_r2739797106
X-GitHub-Login: jasonodoom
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

@mweinelt sorry, didn't mean to ping you so soon. I was working on an abstraction. All fixed
