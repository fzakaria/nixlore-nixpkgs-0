From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: 2.28.4 -> 2.28.5
Date: Tue, 02 Sep 2025 21:31:49 +0000
Message-ID: <439645.c3246863185@nixpkgs.nixlore.dev>
In-Reply-To: <439645@nixpkgs.nixlore.dev>
References: <439645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439645#issuecomment-3246863185
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's meson related. Old autotools-based build system used to build but required fixes like in https://github.com/NixOS/nixpkgs/pull/235990/commits/f97423f87d6d9d20955b09018aaa7c39a80ef870.
I suppose it's nothing new and maybe Meson support is just scuffed?
