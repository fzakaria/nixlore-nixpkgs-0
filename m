From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.bloodyad: 2.1.21 -> 2.5.0 (includes fixes to dependencies)
Date: Thu, 06 Nov 2025 20:41:15 +0000
Message-ID: <457902.rc2500789101@nixpkgs.nixlore.dev>
In-Reply-To: <457902.patch.ac88b6a3bec1@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev> <457902.patch.ac88b6a3bec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902#discussion_r2500789101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/badldap/default.nix b/pkgs/development/python-modules/badldap/default.nix
> @@ -0,0 +1,61 @@
> +{

`badlap` change should not be in the `python3Packages.asyauth-bad -> python3Packages.badauth` commit.
