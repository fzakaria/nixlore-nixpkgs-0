From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python313Packages.dbus-deviation:_remove_unused?= =?utf-8?q?_setuptools=5Fgit_dep,_m=E2=80=A6?=
Date: Sat, 19 Jul 2025 09:52:41 +0000
Message-ID: <426621.rc2217262525@nixpkgs.nixlore.dev>
In-Reply-To: <426621@nixpkgs.nixlore.dev>
References: <426621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426621#discussion_r2217262525
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
> @@ -75,7 +75,7 @@ qtModule {
>        bison
>        coreutils
>        flex
> -      git
> +      #git

unrelated change
