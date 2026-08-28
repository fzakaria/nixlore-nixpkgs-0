From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayidle: add yvnth as maintainer, modernize
Date: Fri, 28 Aug 2026 13:07:51 +0000
Message-ID: <557376.rc3880819775@nixpkgs.nixlore.dev>
In-Reply-To: <557376.rc3880791168@nixpkgs.nixlore.dev>
References: <557376@nixpkgs.nixlore.dev> <557376.rc3880791168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557376#discussion_r3880819775
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayidle/package.nix b/pkgs/by-name/sw/swayidle/package.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-fxDwRfAXb9D6epLlyWnXpy9g8V3ovJRpQ/f3M4jxY/s=";
>    };
>  
> +  __structuredAttrs = true;

done
