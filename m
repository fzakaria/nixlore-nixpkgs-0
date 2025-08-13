From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_25-ea: init at 25-ea-32
Date: Wed, 13 Aug 2025 06:50:38 +0000
Message-ID: <430508.rc2272247379@nixpkgs.nixlore.dev>
In-Reply-To: <430508.rc2271586814@nixpkgs.nixlore.dev>
References: <430508@nixpkgs.nixlore.dev> <430508.rc2271586814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430508#discussion_r2272247379
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
> @@ -3,6 +3,7 @@
>    stdenv,
>    fetchurl,
>    graalvmPackages,
> +  onnxruntime,

Fixed and force-pushed! Thanks!
