From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Fri, 15 Aug 2025 13:50:13 +0000
Message-ID: <433895.rc2279029022@nixpkgs.nixlore.dev>
In-Reply-To: <433895.rc2278760940@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.rc2278760940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2279029022
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  gdk-pixbuf,
> +  glib,
> +  adwaita-icon-theme,
> +  gtk4,
> +  libadwaita,
> +  openssl,
> +  nix-update-script,
> +}:

I believe this is related to the issue above, closing, but if it was a mistake, please feel free to re-open.
