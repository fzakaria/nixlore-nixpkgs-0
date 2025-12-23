From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inform7: update to live src
Date: Tue, 23 Dec 2025 06:51:38 +0000
Message-ID: <473010.rc2642178025@nixpkgs.nixlore.dev>
In-Reply-To: <473010.patch.0a33f838c3b2@nixpkgs.nixlore.dev>
References: <473010@nixpkgs.nixlore.dev> <473010.patch.0a33f838c3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473010#discussion_r2642178025
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inform7/package.nix b/pkgs/by-name/in/inform7/package.nix
> @@ -38,7 +35,7 @@ stdenv.mkDerivation {
>    meta = {
>      description = "Design system for interactive fiction";
>      mainProgram = "i7";
> -    homepage = "http://inform7.com/";
> +    homepage = "http://emshort.com/inform-app-archive";

This is not a homepage, https://ganelson.github.io/inform-website is
