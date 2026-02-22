From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sc: 2024-08-15 -> 7.16_1.1.4, add meta.platforms
Date: Sun, 22 Feb 2026 07:53:08 +0000
Message-ID: <492925.rc2837333005@nixpkgs.nixlore.dev>
In-Reply-To: <492925.rc2837322799@nixpkgs.nixlore.dev>
References: <492925@nixpkgs.nixlore.dev> <492925.rc2837322799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492925#discussion_r2837333005
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sc/package.nix b/pkgs/by-name/sc/sc/package.nix
> @@ -7,13 +7,13 @@
>  }:
>  stdenv.mkDerivation {
>    pname = "sc";
> -  version = "2024-08-15";
> +  version = "7.16_1.1.3-unstable-2026-01-18";

Should be fixed now, it is nice that they put a new version out.
