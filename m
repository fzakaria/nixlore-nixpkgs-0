From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] finalmouse-udev-rules: 2026-01-27 -> 2026-10-16
Date: Wed, 28 Oct 2026 22:36:38 +0000
Message-ID: <580241.rc4406819577@nixpkgs.nixlore.dev>
In-Reply-To: <580241.patch.45f0a9cd308d@nixpkgs.nixlore.dev>
References: <580241@nixpkgs.nixlore.dev> <580241.patch.45f0a9cd308d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580241#discussion_r4406819577
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -25,6 +29,7 @@ stdenv.mkDerivation {
>      runHook postInstall
>    '';
>  
> +

one newline too many?
