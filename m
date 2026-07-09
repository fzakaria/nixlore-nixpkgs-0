From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Thu, 09 Jul 2026 14:54:21 +0000
Message-ID: <519117.rc3552585708@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.1ee6dd7581c4@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.1ee6dd7581c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3552585708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    pango
> +    libx11
> +    libxrandr
> +    libxrender
> +    libxkbcommon
> +    libxext
> +    wayland
> +    wayland-scanner

same as below
