From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ihp-openai: unbreak
Date: Sun, 21 Sep 2025 20:53:21 +0000
Message-ID: <445026.rc2366389403@nixpkgs.nixlore.dev>
In-Reply-To: <445026.rc2366385299@nixpkgs.nixlore.dev>
References: <445026@nixpkgs.nixlore.dev> <445026.rc2366385299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445026#discussion_r2366389403
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

thanks! just want to unbreak it on haskell-updates :+1: I removed the changes such that it only drops the broken.yml entries and adds the maintainership :)
