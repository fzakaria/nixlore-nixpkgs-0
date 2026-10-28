From: "Emiliaaah" <Emiliaaah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] finalmouse-udev-rules: 2026-01-27 -> 2026-10-16
Date: Wed, 28 Oct 2026 22:59:51 +0000
Message-ID: <580241.rc4406981484@nixpkgs.nixlore.dev>
In-Reply-To: <580241.rc4406819577@nixpkgs.nixlore.dev>
References: <580241@nixpkgs.nixlore.dev> <580241.rc4406819577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580241#discussion_r4406981484
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -25,6 +29,7 @@ stdenv.mkDerivation {
>      runHook postInstall
>    '';
>  
> +

Oops added that newline in the wrong commit, should be fixed now.
