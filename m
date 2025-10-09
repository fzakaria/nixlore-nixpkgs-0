From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: 1.08.20121209 -> 109.6, add maintainer
Date: Thu, 09 Oct 2025 18:51:58 +0000
Message-ID: <448928.rc2417689829@nixpkgs.nixlore.dev>
In-Reply-To: <448928.rc2417576573@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev> <448928.rc2417576573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928#discussion_r2417689829
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -2,64 +2,105 @@
> [...]
>    intltool,
>    fontconfig,
>    libzip,
>    zip,
>    zlib,
> +  glm,
> +  cxxtest,
> +  help2man,

Thank you! There are so many unwritten rules in Nixpkgs!
