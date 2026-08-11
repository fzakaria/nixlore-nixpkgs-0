From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools: set licenses
Date: Tue, 11 Aug 2026 19:03:11 +0000
Message-ID: <550609.rc3760896568@nixpkgs.nixlore.dev>
In-Reply-To: <550609.r4909788401@nixpkgs.nixlore.dev>
References: <550609@nixpkgs.nixlore.dev> <550609.r4909788401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550609#discussion_r3760896568
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/getopt/package.nix b/pkgs/by-name/ge/getopt/package.nix
> @@ -28,5 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "http://frodo.looijaard.name/project/getopt";

```suggestion
    homepage = "https://frodo.looijaard.name/project/getopt";
```
Absolute nitpick, but might not hurt while you're here.
