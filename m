From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Wed, 15 Apr 2026 05:00:17 +0000
Message-ID: <474702.rc3084070299@nixpkgs.nixlore.dev>
In-Reply-To: <474702.patch.2234319e750b@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev> <474702.patch.2234319e750b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#discussion_r3084070299
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
> @@ -0,0 +1,42 @@
> +{
> +  applyPatches,
> +  buildDunePackage,
> +  fetchpatch,

Same here.
