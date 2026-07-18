From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with gdal-3.13; vtk_9_6: 9.6.0 -> 9.6.2; python3Packages.vtk: drop wslink; vtk: propagate qttools;
Date: Sat, 18 Jul 2026 12:03:04 +0000
Message-ID: <537721.rc3608314835@nixpkgs.nixlore.dev>
In-Reply-To: <537721.patch.795a776aac5c@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev> <537721.patch.795a776aac5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721#discussion_r3608314835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmmg/package.nix b/pkgs/by-name/pa/parmmg/package.nix

The `vtk: propagate qttools` commit also contains some changes to vtk-full
