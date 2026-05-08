From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.11.1 -> 3.12.0; haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1; haskellPackages.botan-bindings: 0.2.0.0 -> 0.3.0.0
Date: Fri, 08 May 2026 18:02:23 +0000
Message-ID: <518140.rc3210483997@nixpkgs.nixlore.dev>
In-Reply-To: <518140.r4254336049@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev> <518140.r4254336049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140#discussion_r3210483997
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

You can't edit this file directly, this file is auto-generated and any changes would immediately be reverted on the next run of the automation scripts.

You'll need to add an overlay to `configuration-common.nix` instead to pull the new source.
