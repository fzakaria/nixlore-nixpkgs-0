From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {python3Packages.,}soapysdr: 0.8.1-unstable-2025-10-05-03 -> 0.8.1-unstable-2026-01-02
Date: Wed, 29 Jul 2026 20:14:03 +0000
Message-ID: <546964.rc3677744240@nixpkgs.nixlore.dev>
In-Reply-To: <546964.rc3674087640@nixpkgs.nixlore.dev>
References: <546964@nixpkgs.nixlore.dev> <546964.rc3674087640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546964#discussion_r3677744240
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soapysdr/package.nix b/pkgs/by-name/so/soapysdr/package.nix
> @@ -18,15 +18,13 @@
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "soapysdr";
>    # Don't forget to change passthru.abiVersion

Yes, I checked that and the versions were the same
