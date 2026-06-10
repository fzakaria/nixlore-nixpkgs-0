From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Wed, 10 Jun 2026 14:05:18 +0000
Message-ID: <526088.rc3388964033@nixpkgs.nixlore.dev>
In-Reply-To: <526088.rc3339994938@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev> <526088.rc3339994938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#discussion_r3388964033
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisearch/package.nix b/pkgs/by-name/re/redisearch/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  boost,
> +  cargo,
> +  cctools,
> +  cmake,
> +  cpu_features,
> +  eve,
> +  fetchFromGitHub,
> +  fmt,

Package is now separate with 0e72a8d86e02be9aeb14ac7bade7ad03b496df16.
