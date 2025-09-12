From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-bitstream-{100dpi,75dpi,type1}: refactor, move to pkgs/by-name and rename from xorg.fontbitstream*, xorg.fontbitstreamspeedo: drop
Date: Fri, 12 Sep 2025 16:19:04 +0000
Message-ID: <442323.c3285924652@nixpkgs.nixlore.dev>
In-Reply-To: <442323@nixpkgs.nixlore.dev>
References: <442323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442323#issuecomment-3285924652
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and copy the xorg builder.sh to by-name for every package?
i have been doing xorg move prs like this for quite a few packages now https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Amerged+author%3Aquantenzitrone+xorg
the first 4 commits are from https://github.com/NixOS/nixpkgs/pull/437127 btw, which has to be merged first
