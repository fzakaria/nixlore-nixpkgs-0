From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprojector: 3.1.0 -> 3.4.8 and unreadable text fix
Date: Tue, 11 Aug 2026 12:22:58 +0000
Message-ID: <451953.rc3757882077@nixpkgs.nixlore.dev>
In-Reply-To: <451953.rc3507681328@nixpkgs.nixlore.dev>
References: <451953@nixpkgs.nixlore.dev> <451953.rc3507681328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451953#discussion_r3757882077
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprojector/package.nix b/pkgs/by-name/gp/gprojector/package.nix
> @@ -11,11 +11,11 @@
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "gprojector";
> -  version = "3.1.0";
> +  version = "3.4.6";

so we need to just keep updating quickly enough?
