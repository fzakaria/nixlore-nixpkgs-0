From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Mon, 04 May 2026 23:55:59 +0000
Message-ID: <514826.rc3185214542@nixpkgs.nixlore.dev>
In-Reply-To: <514826.rc3178850327@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.rc3178850327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3185214542
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/yb.nix b/nixos/tests/yb.nix

from my comment in #504327 (pr was closed in favor of this one, idk why new pr tho)

> While there are some tests for packages without a module in nixos/tests like aaaaxy, breitbandmessung and vscodium, there also seem to be inlined vm tests in packages like pulsemeter or lychee.
> The contributing docs also don't say anything specific about vm tests for packages without a module, at least not as far as I can find.
