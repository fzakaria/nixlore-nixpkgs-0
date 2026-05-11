From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratty: init at 0.2.0
Date: Mon, 11 May 2026 19:21:38 +0000
Message-ID: <519090.rc3221544319@nixpkgs.nixlore.dev>
In-Reply-To: <519090.rc3221420528@nixpkgs.nixlore.dev>
References: <519090@nixpkgs.nixlore.dev> <519090.rc3221420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519090#discussion_r3221544319
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratty/package.nix b/pkgs/by-name/ra/ratty/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +        ]
> +      }"
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "A GPU-rendered terminal emulator with inline 3D graphics";

thank you, fixed
