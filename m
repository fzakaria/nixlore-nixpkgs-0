From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-ai-generativelanguage: 0.10.0 -> 0.12.0
Date: Thu, 11 Jun 2026 08:29:10 +0000
Message-ID: <530626.r4475027380@nixpkgs.nixlore.dev>
In-Reply-To: <530626@nixpkgs.nixlore.dev>
References: <530626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530626#pullrequestreview-4475027380
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

python3Packages.pgmpy is failing to build on x86_64-darwin.
- https://hydra.nixos.org/build/331392812

python3Packages.flyingsquid depends on pgmpy. no breakage.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
