From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisrs: init at 0.1.23
Date: Mon, 27 Jul 2026 00:06:15 +0000
Message-ID: <545837.rc3653755820@nixpkgs.nixlore.dev>
In-Reply-To: <545837.rc3653680956@nixpkgs.nixlore.dev>
References: <545837@nixpkgs.nixlore.dev> <545837.rc3653680956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545837#discussion_r3653755820
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
> @@ -0,0 +1,65 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +
> +  # nativeBuildInputs

Applied in 0cfb2969b68a (force-pushed).
