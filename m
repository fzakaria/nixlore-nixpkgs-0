From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [9/10]
Date: Fri, 02 Oct 2026 21:51:15 +0000
Message-ID: <567137.rc4170130442@nixpkgs.nixlore.dev>
In-Reply-To: <567137.patch.bbc697e154c8@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev> <567137.patch.bbc697e154c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137#discussion_r4170130442
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/migu/package.nix b/pkgs/by-name/mi/migu/package.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "High-quality Japanese font based on modified M+ fonts and IPA fonts";
> -    homepage = "http://mix-mplus-ipa.osdn.jp/migu/";
> +    homepage = "https://itouhiro.github.io/mixfont-mplus-ipa/migu/";

this one too
