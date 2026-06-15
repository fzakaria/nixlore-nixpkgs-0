From: "ryjelsum" <ryjelsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 3.10.2 -> 3.10.3
Date: Mon, 15 Jun 2026 21:59:54 +0000
Message-ID: <522766.c4712809771@nixpkgs.nixlore.dev>
In-Reply-To: <522766@nixpkgs.nixlore.dev>
References: <522766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522766#issuecomment-4712809771
X-GitHub-Login: ryjelsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to be a pest, but it'd probably be a good idea to push this one through soon, since pmbootstrap 3.10.2 won't be able to build images of the upcoming postmarketOS v26.06 release. I've tested this PR with the `nix-build` command given by the bot and it's successfully built an image of pmOS v26.06 for one of my devices.
