From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stalwart_0_15
Date: Thu, 12 Nov 2026 20:51:30 +0000
Message-ID: <585499.c6835608310@nixpkgs.nixlore.dev>
In-Reply-To: <585499@nixpkgs.nixlore.dev>
References: <585499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585499#issuecomment-6835608310
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by: #586026

@DavidTruby:

> I've seen the same failure as this on a lot of other rust packages in the last few days, specifically `wayle`, `wezterm` and `rusty-path-of-building`, so it's not limited to just `stalwart`

it's because #537108 hit unstable recently
