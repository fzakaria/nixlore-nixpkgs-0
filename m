From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-python: rename from flashinfer
Date: Thu, 13 Aug 2026 15:00:58 +0000
Message-ID: <552305.rc3776481961@nixpkgs.nixlore.dev>
In-Reply-To: <552305.patch.c33dfdf52642@nixpkgs.nixlore.dev>
References: <552305@nixpkgs.nixlore.dev> <552305.patch.c33dfdf52642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552305#discussion_r3776481961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix

In python packages we want to keep the pname, directory and attr in sync, so we want to rename the package as well.
