From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 14:07:59 +0000
Message-ID: <487045.rc2777593031@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2777560630@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2777560630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777593031
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix
> @@ -0,0 +1,106 @@
> [...]
> +  pkg-config,
> +  git,
> +  cacert,
> +
> +  lib,
> +  stdenv,
> +  callPackage,
> +  fetchFromGitHub,

implemented
