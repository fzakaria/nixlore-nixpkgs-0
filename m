From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cook-cli: 0.32.1 -> 0.33.0
Date: Tue, 11 Aug 2026 13:09:28 +0000
Message-ID: <551483.r4906547802@nixpkgs.nixlore.dev>
In-Reply-To: <551483@nixpkgs.nixlore.dev>
References: <551483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551483#pullrequestreview-4906547802
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

could you also add `passthru.updateScript = nix-update-script { };` so it should auto update in the future
