From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sun, 18 Oct 2026 21:08:31 +0000
Message-ID: <571418.rc4308745069@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4308745069
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +        "Photography"
> +      ];
> +      keywords = [
> +        "photo"
> +        "image"
> +        "editor"
> +        "psd"
> +        "photoshop"

Remove `"photoshop"` (https://github.com/storytold/photocraft/commit/424a5d492f600995ee87610b671c6e097f41ec48)
