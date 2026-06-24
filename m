From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nixos/hardware.fw-fanctrl + package fw-fanctrl
Date: Wed, 24 Jun 2026 06:04:13 +0000
Message-ID: <526318.rc3464888668@nixpkgs.nixlore.dev>
In-Reply-To: <526318.patch.fc06773d65fd@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev> <526318.patch.fc06773d65fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318#discussion_r3464888668
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
> @@ -1,35 +1,32 @@
>  {
>    lib,
>    python3Packages,
> -  fw-ectool,
> +  framework-tool,

~~unused input~~

edited: I was wrong
