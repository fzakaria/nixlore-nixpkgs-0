From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iamdata: 0.1.202606121 -> 0.1.202606131
Date: Sat, 13 Jun 2026 17:19:55 +0000
Message-ID: <531254.r4491752345@nixpkgs.nixlore.dev>
In-Reply-To: <531254@nixpkgs.nixlore.dev>
References: <531254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531254#pullrequestreview-4491752345
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

prowler is failed due to python3.13-slack-sdk failing to build that package is unrelated to this PR.

prowler is recently queued to build on hydra but the most recent finished evaluation is failure.
https://hydra.nixos.org/build/331537087

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
