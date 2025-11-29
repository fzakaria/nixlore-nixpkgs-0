From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: stackage LTS 24.16 -> LTS 24.19
Date: Sat, 29 Nov 2025 12:26:24 +0000
Message-ID: <460624.rc2572992009@nixpkgs.nixlore.dev>
In-Reply-To: <460624.patch.2a3ef27b9460@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev> <460624.patch.2a3ef27b9460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624#discussion_r2572992009
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
> @@ -3905,3 +3918,4 @@ dont-distribute-packages:
>   - zoovisitor
>   - zuramaru
>   - zwirn
> + - _4Blocks

This doesn't cause issues?!
