From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Tue, 09 Sep 2025 10:37:37 +0000
Message-ID: <441171.rc2333004202@nixpkgs.nixlore.dev>
In-Reply-To: <441171.rc2332999637@nixpkgs.nixlore.dev>
References: <441171@nixpkgs.nixlore.dev> <441171.rc2332999637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441171#discussion_r2333004202
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

Also needs a run of `treefmt`.
