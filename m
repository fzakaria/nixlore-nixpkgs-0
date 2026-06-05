From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid-helper: {0.2.7 -> 0.2.9, bump to fuse3}
Date: Fri, 05 Jun 2026 12:30:47 +0000
Message-ID: <528340.c4631550764@nixpkgs.nixlore.dev>
In-Reply-To: <528340@nixpkgs.nixlore.dev>
References: <528340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528340#issuecomment-4631550764
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so probably best to bump the package to 0.2.9 and then apply https://github.com/waydroid-helper/waydroid-helper/commit/eb8ccf7a276f95b31972edbd063245704b2b5b2e as a patch. Can drop fuse as dependency all together i think after that
