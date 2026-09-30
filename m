From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.06 -> 26.09
Date: Wed, 30 Sep 2026 16:05:15 +0000
Message-ID: <566767.rc4146697328@nixpkgs.nixlore.dev>
In-Reply-To: <566767.rc4134639608@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev> <566767.rc4134639608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767#discussion_r4146697328
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix

especially considering the fact that bumping the host gcc from 14 to 15 led to a compile warning/error in vboot
