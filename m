From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmeters: init at 0-unstable-2025-12-15
Date: Fri, 28 Nov 2025 23:38:19 +0000
Message-ID: <465089.rc2572656413@nixpkgs.nixlore.dev>
In-Reply-To: <465089.rc2572649482@nixpkgs.nixlore.dev>
References: <465089@nixpkgs.nixlore.dev> <465089.rc2572649482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465089#discussion_r2572656413
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +          xorg.libXi
> +          xorg.libXrandr
> +        ]
> +      }
> +  '';
> +
> +  meta = {
> +    description = " A fast and simple audio metering/visualization program for Linux.";

Added, thanks!
