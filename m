From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 6.0.0 -> 6.0.1
Date: Wed, 08 Oct 2025 21:03:08 +0000
Message-ID: <450029.rc2415031268@nixpkgs.nixlore.dev>
In-Reply-To: <450029.patch.c8996fc1e6ef@nixpkgs.nixlore.dev>
References: <450029@nixpkgs.nixlore.dev> <450029.patch.c8996fc1e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450029#discussion_r2415031268
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
> @@ -12,7 +12,7 @@
>  let
>    paraviewFilesUrl = "https://www.paraview.org/files";
>    doc = fetchurl {
> -    url = "${paraviewFilesUrl}/v6.0/ParaViewGettingStarted-6.0.0.pdf";
> +    url = "${paraviewFilesUrl}/v6.0/ParaViewGettingStarted-6.0.1.pdf";
>      name = "GettingStarted.pdf";
>      hash = "sha256-2ghvb0UXa0Z/YGWzCchB1NKowRdlC/ZQCI3y0tZUdbo=";

doc file hash unchanged
