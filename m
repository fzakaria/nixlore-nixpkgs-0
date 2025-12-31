From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: fix "No impure bin sh" patch
Date: Wed, 31 Dec 2025 19:55:55 +0000
Message-ID: <475699.rc2655835382@nixpkgs.nixlore.dev>
In-Reply-To: <475699.r3621374691@nixpkgs.nixlore.dev>
References: <475699@nixpkgs.nixlore.dev> <475699.r3621374691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475699#discussion_r2655835382
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0002-Remove-impure-dirs.patch b/pkgs/development/tools/build-managers/gnumake/patches/0002-Remove-impure-dirs.patch
> @@ -1,4 +1,4 @@
> -From 2db52008be2e2d504889f4f19318c2ba5a2a4797 Mon Sep 17 00:00:00 2001

NIT: The changes to the second and third patch are unnecessary.
