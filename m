From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Fri, 23 Jan 2026 16:00:49 +0000
Message-ID: <476463.rc2721826642@nixpkgs.nixlore.dev>
In-Reply-To: <476463.rc2718940151@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev> <476463.rc2718940151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#discussion_r2721826642
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
> @@ -21,20 +21,20 @@
>    openssl,
>    pkgsStatic,
>    pkg-config,
> -  qtbase,
> -  qttools,
> +  qt6,
>    wrapGAppsHook3,

done
