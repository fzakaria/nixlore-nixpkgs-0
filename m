From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swytch: init at 1.6.0
Date: Wed, 28 Oct 2026 21:31:57 +0000
Message-ID: <579327.r5689935848@nixpkgs.nixlore.dev>
In-Reply-To: <579327@nixpkgs.nixlore.dev>
References: <579327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579327#pullrequestreview-5689935848
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not totally sure that this package currently meets the requirements for inclusion, as outlined [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md). In particular I wonder whether the project has enough users for the Nixpkgs package to see use, given Nix CI will be spending resources to build it every time something changes. Any thoughts on this? You might also be interested in looking at the [Nix User Repository](https://github.com/nix-community/NUR) as an alternative option.

Aside from that, this looks mostly good to me, just a few comments.
