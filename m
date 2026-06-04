From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.xdg-desktop-portal-pantheon: 8.2.0 -> 8.2.0-unstable-2026-06-04
Date: Thu, 04 Jun 2026 15:49:12 +0000
Message-ID: <527865.rc3357247882@nixpkgs.nixlore.dev>
In-Reply-To: <527865.rc3357223977@nixpkgs.nixlore.dev>
References: <527865@nixpkgs.nixlore.dev> <527865.rc3357223977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527865#discussion_r3357247882
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
> @@ -19,15 +19,15 @@
> [...]
>    pname = "xdg-desktop-portal-pantheon";
> -  version = "8.2.0";
> +  version = "8.2.0-unstable-2026-06-04";
>  
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = "portals";
> -    tag = version;

I guess I won't block on this :-)
