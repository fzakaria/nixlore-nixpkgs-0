From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lagrange:_1.21.2_=E2=86=92_2.0.3?=
Date: Tue, 17 Nov 2026 11:33:45 +0000
Message-ID: <584925.rc4598989171@nixpkgs.nixlore.dev>
In-Reply-To: <584925.patch.1a478b1e34f9@nixpkgs.nixlore.dev>
References: <584925@nixpkgs.nixlore.dev> <584925.patch.1a478b1e34f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584925#discussion_r4598989171
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lagrange/package.nix b/pkgs/by-name/la/lagrange/package.nix
> @@ -22,13 +25,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lagrange";
> -  version = "1.21.2";
> +  version = "2.0.3";
>  
>    src = fetchFromGitHub {

Why not get this from codeberg too?
