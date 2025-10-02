From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an Agda team
Date: Thu, 02 Oct 2025 10:26:52 +0000
Message-ID: <447957.rc2398218713@nixpkgs.nixlore.dev>
In-Reply-To: <447957.patch.b89e10d0a9d6@nixpkgs.nixlore.dev>
References: <447957@nixpkgs.nixlore.dev> <447957.patch.b89e10d0a9d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447957#discussion_r2398218713
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -364,6 +364,7 @@ package-maintainers:
>      - amazonka
>    ncfavier:
>      - Agda
> +    - agda2hs

Can you run regenerate-hackage-packages.sh if you're not on Darwin?
