From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.0 -> 0.60.3
Date: Mon, 16 Feb 2026 00:26:30 +0000
Message-ID: <488091.c3905748420@nixpkgs.nixlore.dev>
In-Reply-To: <488091@nixpkgs.nixlore.dev>
References: <488091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488091#issuecomment-3905748420
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

I just wanted to add: I've been daily driving 0.60.2 and now 0.60.3 [(as an overlay that's the same hashes as this PR)](https://github.com/DieracDelta/flakes/blob/bba05cc90debbd0d551a31d6e63f95147ec32fd8/overlays/packages.nix#L407). It's not 100% the same (I'm running a few of the new wasm plugins) and I'm not on stable. But just as some empirical data--I think this should reproducibly work on master.
