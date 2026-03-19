From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Thu, 19 Mar 2026 17:06:54 +0000
Message-ID: <489510.c4091775443@nixpkgs.nixlore.dev>
In-Reply-To: <489510@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#issuecomment-4091775443
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 1.10.0 (current latest as of March 2026).  
`nix-build -A python3Packages.xai-sdk` succeeds and all 531 upstream tests pass.  
Commit message updated and kept the exact two-commit structure requested.

@erooke (already approved the structure) — ready for review whenever convenient.  
@natsukium would you mind a quick look? Thanks!
