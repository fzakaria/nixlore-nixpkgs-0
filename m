From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rocketcea: init at 1.2.1
Date: Fri, 26 Dec 2025 06:41:09 +0000
Message-ID: <474253.rc2647647303@nixpkgs.nixlore.dev>
In-Reply-To: <474253.patch.4349cb04b327@nixpkgs.nixlore.dev>
References: <474253@nixpkgs.nixlore.dev> <474253.patch.4349cb04b327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474253#discussion_r2647647303
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rocketcea/default.nix b/pkgs/development/python-modules/rocketcea/default.nix
> @@ -0,0 +1,54 @@
> +{ lib
> +, buildPythonPackage

nixfmt v1 must be used (see the contributing docs)
