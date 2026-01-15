From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Thu, 15 Jan 2026 08:05:40 +0000
Message-ID: <478011.rc2693360614@nixpkgs.nixlore.dev>
In-Reply-To: <478011.rc2676237237@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.rc2676237237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2693360614
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +  python312,
> +  stdenv,
> +  fetchYarnDeps,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  yarnInstallHook,
> +  lib,
> +  pkgs,

Done
