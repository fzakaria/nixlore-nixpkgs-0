From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] Mate toplevel
Date: Tue, 10 Feb 2026 15:47:33 +0000
Message-ID: <488488.rc2788758702@nixpkgs.nixlore.dev>
In-Reply-To: <488488.patch.4797e6471b4d@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev> <488488.patch.4797e6471b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488#discussion_r2788758702
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
> @@ -103,7 +102,7 @@ let
>  
>        cajaExtensions = [
>          caja-extensions
> -      ];
> +      ];.’

👀
