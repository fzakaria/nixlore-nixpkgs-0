From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cma: 4.4.0 -> 4.4.1 ; python312Packages.pymoo: disable test that fails on Darwin due to numeric precision differences (python 3.12 only)
Date: Wed, 17 Dec 2025 03:11:10 +0000
Message-ID: <471495.rc2625436334@nixpkgs.nixlore.dev>
In-Reply-To: <471495.rc2625188280@nixpkgs.nixlore.dev>
References: <471495@nixpkgs.nixlore.dev> <471495.rc2625188280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471495#discussion_r2625436334
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix

Well, nuts. Thank you for catching this. Fixed.
