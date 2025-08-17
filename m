From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprmagnifier: init at unstable-2025-05-16
Date: Sun, 17 Aug 2025 22:07:07 +0000
Message-ID: <434540.rc2281037468@nixpkgs.nixlore.dev>
In-Reply-To: <434540.rc2281032114@nixpkgs.nixlore.dev>
References: <434540@nixpkgs.nixlore.dev> <434540.rc2281032114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434540#discussion_r2281037468
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmagnifier/package.nix b/pkgs/by-name/hy/hyprmagnifier/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildInputs = [
> +    wayland-protocols
> +    wayland
> +    libxkbcommon
> +    pango
> +    libjpeg
> +    hyprutils
> +  ];

Really good, thanks so much
