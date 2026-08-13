From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mango: 0.16.0 -> 0.16.1, swayfx-unwrapped: 0.5.3 -> 0.6, merge scenefx
Date: Thu, 13 Aug 2026 09:32:43 +0000
Message-ID: <552219.r4925510660@nixpkgs.nixlore.dev>
In-Reply-To: <552219@nixpkgs.nixlore.dev>
References: <552219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552219#pullrequestreview-4925510660
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Personally, I also think that what is done here is the correct approach, seeing as `scenefx` is a niche and slow-moving package and I would rather not bloat up nixpkgs more with unneeded packages/aliases.

But it seems not everyone shares this sentiment; I am also _fine_ with the approach in https://github.com/NixOS/nixpkgs/pull/549685

Reviewed-by: Swarsel <Swarsel@users.noreply.github.com>
