From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 08:42:54 +0000
Message-ID: <547171.rc3719178128@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.673289b13088@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.673289b13088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3719178128
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/README.md b/pkgs/by-name/ni/nixos-secrets/README.md
> @@ -0,0 +1,269 @@
> [...]
> +## Generator backends
> +
> +Generator backends are specified in a similar manner to prompt backends:
> +
> +```nix
> +{
> +  vars.generatorBackends.plain = {
> +    # ...

a bigger example would be better here
