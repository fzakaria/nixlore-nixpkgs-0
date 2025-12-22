From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm: Memory access fault on Strix Halo AMD RYZEN AI MAX+ 395 w/ Radeon 8060S (GFX1151)
Date: Mon, 22 Dec 2025 02:39:09 +0000
Message-ID: <472876.c3680113362@nixpkgs.nixlore.dev>
In-Reply-To: <472876@nixpkgs.nixlore.dev>
References: <472876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472876#issuecomment-3680113362
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not. I try to keep my system as "standard" as I can. I also did not try to use the 7.1 rocm patch that is currently in development.

The firmware revert will appear in nixos-unstable soon (see https://github.com/NixOS/nixpkgs/pull/472914 ) and might be merged into nixos-25.11 several weeks later.
