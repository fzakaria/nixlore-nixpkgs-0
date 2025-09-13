From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-bh{,-lucidatypewriter}-{100,75}dpi: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Sat, 13 Sep 2025 21:25:34 +0000
Message-ID: <437127.c3288864242@nixpkgs.nixlore.dev>
In-Reply-To: <437127@nixpkgs.nixlore.dev>
References: <437127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437127#issuecomment-3288864242
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i moved the potentially breaking stuff into a single commit that can be easily reverted
from a discussion in https://github.com/NixOS/nixpkgs/pull/442323
