From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 14:35:25 +0000
Message-ID: <484655.rc2736936260@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2736425585@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2736425585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2736936260
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
> @@ -6,7 +6,7 @@
>    curly,
>    fmt,
>    bos,
> -  cmdliner,
> +  cmdliner_1,

Thanks for the hint. This is indeed cleaner.
