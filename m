From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_h2o:_2.3.0-rolling-2025-08-22_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2025-09-05?=
Date: Sun, 07 Sep 2025 21:37:26 +0000
Message-ID: <437033.rc2328855874@nixpkgs.nixlore.dev>
In-Reply-To: <437033.rc2317077192@nixpkgs.nixlore.dev>
References: <437033@nixpkgs.nixlore.dev> <437033.rc2317077192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437033#discussion_r2328855874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "h2o";
> -  version = "2.3.0-rolling-2025-08-22";
> +  version = "2.3.0-rolling-2025-08-29";

Only thing that I find noteworthy here is that you did 6 commits but this could be one. Is there a deeper reason behind that?
