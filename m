From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Wed, 01 Oct 2025 01:00:34 +0000
Message-ID: <431371.rc2393178917@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2393150750@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2393150750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393178917
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    libglvnd
> +    udev
> +    libuuid
> +    libappindicator-gtk3
> +    libdbusmenu-gtk3
> +    gtk2-x11
> +    gnome2.gtkglext
> +    openssl_1_1

I am afraid that this pull request maybe blocked just due to this.
