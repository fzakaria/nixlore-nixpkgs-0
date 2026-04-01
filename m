From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] processing: Use jogl from nixpkgs
Date: Wed, 01 Apr 2026 19:04:30 +0000
Message-ID: <502018.rc3024067646@nixpkgs.nixlore.dev>
In-Reply-To: <502018.rc3020714074@nixpkgs.nixlore.dev>
References: <502018@nixpkgs.nixlore.dev> <502018.rc3020714074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502018#discussion_r3024067646
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
> @@ -2,7 +2,6 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  fetchurl,
>    unzip,

Removed
