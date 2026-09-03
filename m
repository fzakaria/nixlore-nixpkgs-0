From: "gamma3591" <gamma3591@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.41.1 -> 0.42.0
Date: Thu, 03 Sep 2026 09:05:13 +0000
Message-ID: <559061.rc3922885815@nixpkgs.nixlore.dev>
In-Reply-To: <559061.rc3917202841@nixpkgs.nixlore.dev>
References: <559061@nixpkgs.nixlore.dev> <559061.rc3917202841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559061#discussion_r3922885815
X-GitHub-Login: gamma3591
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
> @@ -1,11 +1,11 @@
>  {
>    stdenv,
>    lib,
> -  buildGo126Module,
> +  buildGo127Module,
>    fetchFromGitHub,
>    makeWrapper,
>    llvmPackages_20,

Change made
