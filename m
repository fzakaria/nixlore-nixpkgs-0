From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: workaround of release circle
Date: Mon, 15 Sep 2025 06:00:51 +0000
Message-ID: <438943.rc2347950362@nixpkgs.nixlore.dev>
In-Reply-To: <438943.rc2346993790@nixpkgs.nixlore.dev>
References: <438943@nixpkgs.nixlore.dev> <438943.rc2346993790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438943#discussion_r2347950362
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/update.sh b/pkgs/by-name/ya/yandex-music/update.sh
> @@ -8,6 +8,7 @@ REPO="yandex-music-linux"
>  URL="https://api.github.com/repos/$OWNER/$REPO"
>  RAW="https://raw.githubusercontent.com/$OWNER/$REPO"
>  
> +pname="yandex-music"

Done
