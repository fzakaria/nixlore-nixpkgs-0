From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ghcup: deprecate
Date: Wed, 21 Jan 2026 09:40:36 +0000
Message-ID: <481229.rc2711746334@nixpkgs.nixlore.dev>
In-Reply-To: <481229.patch.a415f7340b5a@nixpkgs.nixlore.dev>
References: <481229@nixpkgs.nixlore.dev> <481229.patch.a415f7340b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481229#discussion_r2711746334
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix

I have a slight suspicion that throws like this don’t belong in this file, but I don’t have a clue. @wolfgangwalther, you certainly know this, don’t you?
