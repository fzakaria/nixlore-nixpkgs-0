From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: serious-sam-classic-vulkan
Date: Sat, 13 Sep 2025 23:23:45 +0000
Message-ID: <442359.c3288948836@nixpkgs.nixlore.dev>
In-Reply-To: <442359@nixpkgs.nixlore.dev>
References: <442359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442359#issuecomment-3288948836
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, user error on my part. I thought when you said locally, you meant running a `nix build` from nixpkgs instead of directly from the package.nix. Working as intended that way, so probably a Hydra thing. Thank you!
