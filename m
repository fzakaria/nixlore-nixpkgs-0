From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer/tools: refactor to allow overriding installer tools.
Date: Sat, 02 Sep 2023 22:26:13 +0000
Message-ID: <249092.c1703954463@nixpkgs.nixlore.dev>
In-Reply-To: <249092@nixpkgs.nixlore.dev>
References: <249092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249092#issuecomment-1703954463
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius makes sense, done. I think most of these scripts are not too complicated and don't require a lot of maintenance, so I'm fine being listed as their maintainer.

The only one that I left empty is nixos-generate-hardware since I know very little Perl.

I also added the licence and mainProgram fields at the same time, for good measure.
