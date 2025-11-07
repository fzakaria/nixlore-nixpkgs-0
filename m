From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: 3.13.1 -> 3.13.2
Date: Fri, 07 Nov 2025 08:17:27 +0000
Message-ID: <457672.rc2502074187@nixpkgs.nixlore.dev>
In-Reply-To: <457672.rc2502052844@nixpkgs.nixlore.dev>
References: <457672@nixpkgs.nixlore.dev> <457672.rc2502052844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457672#discussion_r2502074187
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix

Indeed, the test is now automatically skipped if isal can't be imported.
