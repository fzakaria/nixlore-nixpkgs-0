From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-compute-runtime: 25.22.33944.8 -> 25.27.34303.6
Date: Fri, 08 Aug 2025 05:56:17 +0000
Message-ID: <431200.r3099548108@nixpkgs.nixlore.dev>
In-Reply-To: <431200@nixpkgs.nixlore.dev>
References: <431200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431200#pullrequestreview-3099548108
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1:  Looks good to me. Thank you for updating this package. We might need this update for our internal nix packaging for `Intel LLVM C/C++ Compiler`, which will eventually become the backbone of all `OneAPI` GPU/HW Acceleration programs through its `llvm.stdenv` just like RoCM.

So we'd appreciate if this could get merged as soon as possible.

Reviewed-by: izelnakri <izelnakri@users.noreply.github.com>
