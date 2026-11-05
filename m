From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix build number and commit
Date: Thu, 05 Nov 2026 21:33:54 +0000
Message-ID: <583790.r5792460356@nixpkgs.nixlore.dev>
In-Reply-To: <583790@nixpkgs.nixlore.dev>
References: <583790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583790#pullrequestreview-5792460356
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Plain nix-update llama-cpp updates the package only partially, and nix-update -u is needed to run update.sh. Optional, but it might be worth noting somewhere.

Reviewed-by: recutita <recutita@users.noreply.github.com>
