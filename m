From: "quotejericho" <quotejericho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mignon-icon-theme: init at 2025-09-22
Date: Sat, 13 Sep 2025 16:17:10 +0000
Message-ID: <442500.rc2346814632@nixpkgs.nixlore.dev>
In-Reply-To: <442500.rc2345974525@nixpkgs.nixlore.dev>
References: <442500@nixpkgs.nixlore.dev> <442500.rc2345974525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442500#discussion_r2346814632
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  buildInputs = [
> +    gtk3
> +    mint-y-icons
> +    hicolor-icon-theme
> +    adwaita-icon-theme
> +    kdePackages.breeze-icons
> +  ];

How would I do that?
