From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 26 Jan 2026 17:45:27 +0000
Message-ID: <479132.rc2728616434@nixpkgs.nixlore.dev>
In-Reply-To: <479132.rc2727924944@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.rc2727924944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2728616434
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  gtk3,
> +  libsoup_3,
> +  librsvg,
> +  libappindicator-gtk3,
> +  glib-networking,
> +  openssl,
> +  webkitgtk_4_1,
> +  gst_all_1,

I will test the PR with nixpkgs-review later when I have some time
