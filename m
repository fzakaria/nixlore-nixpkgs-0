From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.swift: 2.37.1 -> 2.38.1
Date: Fri, 10 Jul 2026 15:20:01 +0000
Message-ID: <540392.r4672731417@nixpkgs.nixlore.dev>
In-Reply-To: <540392@nixpkgs.nixlore.dev>
References: <540392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540392#pullrequestreview-4672731417
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

aarch64-darwin fails due to pyeclib failing to build which is true on hydra.

https://hydra.nixos.org/build/337033491/nixlog/1

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
