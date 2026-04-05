From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: 0.35.3 -> 0.36.0
Date: Sun, 05 Apr 2026 06:34:52 +0000
Message-ID: <506800.rc3036489303@nixpkgs.nixlore.dev>
In-Reply-To: <506800.patch.4bc5b0c2d796@nixpkgs.nixlore.dev>
References: <506800@nixpkgs.nixlore.dev> <506800.patch.4bc5b0c2d796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506800#discussion_r3036489303
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -117,6 +117,7 @@ buildNpmPackage (finalAttrs: {
>        xiaoxiangmoe
>        FlameFlag
>        taranarmo
> +      caverav

This should be in a separate commit
