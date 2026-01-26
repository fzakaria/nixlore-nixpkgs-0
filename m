From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: add pname and version, also move to by-name
Date: Mon, 26 Jan 2026 09:51:23 +0000
Message-ID: <482978.c3798717785@nixpkgs.nixlore.dev>
In-Reply-To: <482978@nixpkgs.nixlore.dev>
References: <482978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482978#issuecomment-3798717785
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Slight preference to have this in `pkgs/development/haskell-modules/cabal2nix-wrapper.nix` or similar, but don't feel too strongly.

To my knowledge, all pkgs exposed in the top-level will at some point be moved to pkgs/by-name
