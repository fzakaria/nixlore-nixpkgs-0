From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: 2.10.5 -> 2.12.0
Date: Mon, 03 Nov 2025 16:06:43 +0000
Message-ID: <457801.rc2487029721@nixpkgs.nixlore.dev>
In-Reply-To: <457801.rc2486980017@nixpkgs.nixlore.dev>
References: <457801@nixpkgs.nixlore.dev> <457801.rc2486980017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457801#discussion_r2487029721
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
> @@ -15,9 +15,7 @@
>  }:
>  
>  let
> -  _version = "2.10.5";
> -  _build = "488";
> -  version = "${_version}-${_build}";
> +  version = "2.12.0";

Done
