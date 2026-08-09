From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dashscope: 1.25.9 -> 1.26.6
Date: Sun, 09 Aug 2026 04:09:29 +0000
Message-ID: <550380.r4890482832@nixpkgs.nixlore.dev>
In-Reply-To: <550380@nixpkgs.nixlore.dev>
References: <550380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550380#pullrequestreview-4890482832
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I attempetd to run nixpkgs-review-gha with aarch64-darwin but it timed out. https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31266988375
from that log `python313Packages.dashscope` is failing to build? but both are failing to build on hydra. so no rgression.

https://hydra.nixos.org/build/340358603
https://hydra.nixos.org/build/340325741

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
