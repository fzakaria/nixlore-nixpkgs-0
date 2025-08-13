From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Wed, 13 Aug 2025 19:34:13 +0000
Message-ID: <428670.rc2274424167@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264701108@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264701108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274424167
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      with Seiko Epson Color Ink Jet Printers.
> +
> +      This printer driver is supporting the following printers.
> +
> +      Epson Stylus Office BX925
> +      Epson WorkForce 840
> +
> +      License: LGPL and SEIKO EPSON CORPORATION SOFTWARE LICENSE AGREEMENT

Thanks for pointing that out. I've changed it as suggested.
