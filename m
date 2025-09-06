From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-pam 1.17.1
Date: Sat, 06 Sep 2025 14:30:59 +0000
Message-ID: <440546.c3262287290@nixpkgs.nixlore.dev>
In-Reply-To: <440546@nixpkgs.nixlore.dev>
References: <440546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440546#issuecomment-3262287290
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this can be reproduced with Nixpkgs' `pkgsLLVM.linuxPackages` yet, as I already cherry-picked #440075 for my kernels. I think this can be closed until that is merged.
