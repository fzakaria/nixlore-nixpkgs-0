From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib.systems: add ARM64EC MinGW and i686 LLVM MinGW
Date: Fri, 04 Dec 2026 17:56:29 +0000
Message-ID: <597544.rc4803681683@nixpkgs.nixlore.dev>
In-Reply-To: <597544.patch.4f10c0296890@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev> <597544.patch.4f10c0296890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544#discussion_r4803681683
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix

So does this fix llvm compiler-rt meaning we can compile stuff for MinGW using llvm platforms?
