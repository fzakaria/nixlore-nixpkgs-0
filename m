From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Mon, 08 Dec 2025 19:16:07 +0000
Message-ID: <456511.rc2599825169@nixpkgs.nixlore.dev>
In-Reply-To: <456511.rc2599591505@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.rc2599591505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2599825169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
> @@ -38,6 +42,11 @@ buildPythonPackage rec {
>      dbus-fast

https://github.com/hbldh/bleak/blob/b0ec3f51e4fbe266e2c65c8bea2ca115a51b796f/pyproject.toml#L43
