From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pysptk: migrate to pyproject, enable __structuredAttrs, use finalAttrs, enable tests
Date: Sat, 01 Aug 2026 19:08:22 +0000
Message-ID: <532986.rc3696401427@nixpkgs.nixlore.dev>
In-Reply-To: <532986.patch.aae4bb317db0@nixpkgs.nixlore.dev>
References: <532986@nixpkgs.nixlore.dev> <532986.patch.aae4bb317db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532986#discussion_r3696401427
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix

seems setuptools should go in here as well
