From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Sat, 30 Aug 2025 10:49:40 +0000
Message-ID: <431973.rc2311898796@nixpkgs.nixlore.dev>
In-Reply-To: <431973.rc2311656670@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev> <431973.rc2311656670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#discussion_r2311898796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -216,6 +219,7 @@ let
>        rocm-comgr
>        rocm-device-libs
>        rocm-runtime
> +      rocm-smi

@LunNova
