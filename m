From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Wed, 01 Jul 2026 15:21:03 +0000
Message-ID: <511890.rc3507114093@nixpkgs.nixlore.dev>
In-Reply-To: <511890.patch.daf29e3004ee@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev> <511890.patch.daf29e3004ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#discussion_r3507114093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -123,6 +124,11 @@ let
>        version = "v8.3.3.23+5";
>        hash = "sha256-+53jzvmGltD1yjXAimLl8zL1V4YDc1qF1PUFSeyiUm8=";
>      }
> +    {

Can we trim that list?
