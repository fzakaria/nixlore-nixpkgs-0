From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] space-station-14-launcher: 0.33.0 -> 0.37.1
Date: Mon, 16 Feb 2026 15:43:31 +0000
Message-ID: <476596.c3909165795@nixpkgs.nixlore.dev>
In-Reply-To: <476596@nixpkgs.nixlore.dev>
References: <476596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476596#issuecomment-3909165795
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While technically redundant I can cherry-pick https://github.com/NixOS/nixpkgs/commit/74d587a4d31b436ee616120b57281501f04910e2 (and https://github.com/NixOS/nixpkgs/commit/80c5b9340b705fb7ba19dac275c3c6de51d652ca) as well here and not need to deal with merge conflicts, but that would introduce changes to other packages which I'm not comfortable doing in this PR.
