From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Tue, 21 Oct 2025 16:55:14 +0000
Message-ID: <453264.rc2449046806@nixpkgs.nixlore.dev>
In-Reply-To: <453264.rc2448037657@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev> <453264.rc2448037657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#discussion_r2449046806
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    hyprwire
> +    libdrm
> +    libqalculate
> +    libxkbcommon
> +    pixman
> +  ];
> +
> +  meta = with lib; {

I'll do this.
I thought that I already did this, oops.
