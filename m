From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: init native LLVM
Date: Sat, 29 Nov 2025 16:12:47 +0000
Message-ID: <463395.c3591778784@nixpkgs.nixlore.dev>
In-Reply-To: <463395@nixpkgs.nixlore.dev>
References: <463395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463395#issuecomment-3591778784
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you tested this on aarch64, where pfm is just disabled: https://github.com/NixOS/nixpkgs/blob/2fad6eac6077f03fe109c4d4eb171cf96791faa4/pkgs/development/compilers/llvm/common/llvm/default.nix#L33
