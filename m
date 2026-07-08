From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Wed, 08 Jul 2026 06:44:05 +0000
Message-ID: <535735.c4912084427@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-4912084427
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is ready for the staging round, I'll do more fixes there if we hit any regressions.

https://github.com/NixOS/nixpkgs/pull/535735#pullrequestreview-4581645648

> I know I'm repeating myself but in the blog post I explain we can upstream to glibc once we have battle tested this in nixpkgs first.

So I think it's well-established that unstable is a misnomer and actually rolling.
Can we not use people using that as a testbed, please?

If you're confident that the patch is fine, send it upstream.
