From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-cleanup: init at 0.1.0
Date: Fri, 07 Aug 2026 21:13:40 +0000
Message-ID: <550243.r4886591655@nixpkgs.nixlore.dev>
In-Reply-To: <550243@nixpkgs.nixlore.dev>
References: <550243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550243#pullrequestreview-4886591655
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use the provided PR template and follow the contribution guidelines outlined in `CONTRIBUTING.md`


Also, including Steam shader cache cleanup feels a bit too opinionated for this code to live in `nixpkgs` repo (I mean the `.py` itself, the `.nix` build recipe might be okay, but I'm assume this is largely vibecoded and has relatively slim chances of being useful)
