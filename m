From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neverball: add support for darwin
Date: Sat, 03 Jan 2026 17:55:23 +0000
Message-ID: <475399.rc2659055835@nixpkgs.nixlore.dev>
In-Reply-To: <475399.rc2658787406@nixpkgs.nixlore.dev>
References: <475399@nixpkgs.nixlore.dev> <475399.rc2658787406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475399#discussion_r2659055835
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
> @@ -74,6 +111,6 @@ stdenv.mkDerivation rec {
>        gpl3Only
>      ];
>      maintainers = [ ];

Okay, I think I did that correctly now.
