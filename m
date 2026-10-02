From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [9/10]
Date: Fri, 02 Oct 2026 21:50:35 +0000
Message-ID: <567137.rc4170126350@nixpkgs.nixlore.dev>
In-Reply-To: <567137.patch.18347eef92e9@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev> <567137.patch.18347eef92e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137#discussion_r4170126350
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/migmix/package.nix b/pkgs/by-name/mi/migmix/package.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "High-quality Japanese font based on M+ fonts and IPA fonts";
> -    homepage = "http://mix-mplus-ipa.osdn.jp/migmix";
> +    homepage = "https://itouhiro.github.io/mixfont-mplus-ipa/migmix/";

how can i verify this one?
