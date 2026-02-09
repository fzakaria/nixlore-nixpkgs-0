From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladerf: rename from libbladeRF, enable structuredAttrs & strictDeps
Date: Mon, 09 Feb 2026 08:20:54 +0000
Message-ID: <488485.rc2781241025@nixpkgs.nixlore.dev>
In-Reply-To: <488485.patch.8905042dd37b@nixpkgs.nixlore.dev>
References: <488485@nixpkgs.nixlore.dev> <488485.patch.8905042dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488485#discussion_r2781241025
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The changes to hackage-packges.nix will be reverted on the next run of hackage2nix. @sternenseemann what's the right fix for that?
