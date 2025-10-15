From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddhx: init at 0.9.1
Date: Wed, 15 Oct 2025 04:04:19 +0000
Message-ID: <451641.rc2431050861@nixpkgs.nixlore.dev>
In-Reply-To: <451641.rc2430769086@nixpkgs.nixlore.dev>
References: <451641@nixpkgs.nixlore.dev> <451641.rc2430769086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451641#discussion_r2431050861
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddhx/package.nix b/pkgs/by-name/dd/ddhx/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  buildDubPackage,
> +  fetchFromGitHub,
> +}:
> +buildDubPackage rec {

Done
