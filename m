From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 16.0.3 -> 16.0.4; forgejo-lts: 15.0.7 -> 15.0.8
Date: Thu, 10 Sep 2026 15:40:11 +0000
Message-ID: <561910.c5621347934@nixpkgs.nixlore.dev>
In-Reply-To: <561910@nixpkgs.nixlore.dev>
References: <561910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561910#issuecomment-5621347934
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking back at some of the previous PRs, only @emilylange has run these on aarch64-linux.

fwiw I only ever build `aarch64-linux` on [aarch64-build-box.nix-community.org](https://nix-community.org/community-builders/), which is an Ampere Altra Q80-30[^1]. I don't own any meaningful `aarch64-linux` hardware myself.

[^1]: https://github.com/nix-community/infra/blob/34349c9ab4271fa790affce402709e1485462bab/docs/infrastructure.md#aarch64-build-boxnix-communityorg---build05
