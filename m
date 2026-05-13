From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 4.5 -> 4.5-unstable-2026-04-17
Date: Wed, 13 May 2026 06:59:02 +0000
Message-ID: <519660.rc3232136403@nixpkgs.nixlore.dev>
In-Reply-To: <519660.rc3232081347@nixpkgs.nixlore.dev>
References: <519660@nixpkgs.nixlore.dev> <519660.rc3232081347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519660#discussion_r3232136403
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
> @@ -11,13 +11,17 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "android-file-transfer";
> -  version = "4.5";
> +  version = "4.5-unstable-2026-04-17";

ah, that's the future version...
