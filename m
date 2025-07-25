From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pricehist: migrate to by-name
Date: Fri, 25 Jul 2025 14:22:34 +0000
Message-ID: <427757.rc2231223334@nixpkgs.nixlore.dev>
In-Reply-To: <427757.patch.bb704e81aa03@nixpkgs.nixlore.dev>
References: <427757@nixpkgs.nixlore.dev> <427757.patch.bb704e81aa03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427757#discussion_r2231223334
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
> @@ -35,17 +27,17 @@ buildPythonApplication rec {
>    nativeBuildInputs = [

This is an empty list...
