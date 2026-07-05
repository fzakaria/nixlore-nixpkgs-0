From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rux: init at 0.3.0
Date: Sun, 05 Jul 2026 17:24:05 +0000
Message-ID: <538690.rc3525305046@nixpkgs.nixlore.dev>
In-Reply-To: <538690.patch.f4d03639384e@nixpkgs.nixlore.dev>
References: <538690@nixpkgs.nixlore.dev> <538690.patch.f4d03639384e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538690#discussion_r3525305046
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rux/package.nix b/pkgs/by-name/ru/rux/package.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, llvmPackages_22

Please run nixfmt on this file
