From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Wed, 26 Aug 2026 19:20:00 +0000
Message-ID: <543477.rc3865990085@nixpkgs.nixlore.dev>
In-Reply-To: <543477.rc3865914130@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev> <543477.rc3865914130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#discussion_r3865990085
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -113,7 +113,6 @@ stdenv.mkDerivation rec {
>    runtimeDeps = [
>      unzip
>      zip
> -    p7zip
>      xz
>      gzip
>      bzip2

Done.
