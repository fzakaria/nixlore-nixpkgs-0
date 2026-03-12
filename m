From: "tommens" <tommens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swh: unbreak on `aarch64-darwin`
Date: Thu, 12 Mar 2026 10:45:25 +0000
Message-ID: <498641.c4045725092@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641#issuecomment-4045725092
X-GitHub-Login: tommens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran the instruction "nix run github:drupol/nixpkgs/push-zlltnuullloq#swh" on my MacBook M2 Pro locally with nix 2.34.0 installed, and everything seems to work fine. No installation, build or test errors anymore. (I did not really execute the swh tool in detail after its installation, though.)
