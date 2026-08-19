From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskellPackages.*: drop some inactive maintainers
Date: Wed, 19 Aug 2026 06:50:00 +0000
Message-ID: <553837.rc3810698958@nixpkgs.nixlore.dev>
In-Reply-To: <553837.rc3804357090@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev> <553837.rc3804357090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837#discussion_r3810698958
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -199,20 +193,8 @@ package-maintainers:
>      - nvfetcher
>      - arch-web
>      - uusi

> Could you leave me with just `termonad`?

@cdepillabout done.



> Also I believe I'm marked as a maintainer for some of the other Haskell-related stuff in Nixpkgs (like tests and other things). Feel free to remove me there as well.

Removed you from the stack version test. All other pings come through the @NixOS/haskell team of which I am only a regular member, not a maintainer. You can either leave the [team](https://github.com/orgs/NixOS/teams/haskell) yourself, or one of @maralorn or @sternenseemann can remove you there.
