From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.196.5 -> 0.196.6
Date: Sat, 26 Jul 2025 09:22:10 +0000
Message-ID: <428205.rc2232822137@nixpkgs.nixlore.dev>
In-Reply-To: <428205.rc2231786411@nixpkgs.nixlore.dev>
References: <428205@nixpkgs.nixlore.dev> <428205.rc2231786411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428205#discussion_r2232822137
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -139,7 +139,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      '';
>  
>    useFetchCargoVendor = true;

Oh I forgot about this, sorry for making you repeat ^^
