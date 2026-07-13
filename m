From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: require big-parallel to fix build
Date: Mon, 13 Jul 2026 00:44:40 +0000
Message-ID: <541088.c4953472844@nixpkgs.nixlore.dev>
In-Reply-To: <541088@nixpkgs.nixlore.dev>
References: <541088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541088#issuecomment-4953472844
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you move the requiredSystemFeatures = [ "big-parallel" ] into the mkDerivation in base.nix instead?

Done, thanks!
