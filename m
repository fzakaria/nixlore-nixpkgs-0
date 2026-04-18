From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use configuration file instead of scattered env vars
Date: Sat, 18 Apr 2026 20:11:21 +0000
Message-ID: <510385.c4274481359@nixpkgs.nixlore.dev>
In-Reply-To: <510385@nixpkgs.nixlore.dev>
References: <510385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510385#issuecomment-4274481359
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc this [broke `nixosTests.sway`](https://hydra.nixos.org/build/326671779/nixlog/1232) test, which is a channel blocker
