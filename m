From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-lts: 7.0.2 -> 7.0.2-unstable-2026-11-27
Date: Fri, 27 Nov 2026 13:54:00 +0000
Message-ID: <594056.c7220081385@nixpkgs.nixlore.dev>
In-Reply-To: <594056@nixpkgs.nixlore.dev>
References: <594056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594056#issuecomment-7220081385
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm ok with this, but I'll mention that stgraber gave me the impression using the branch wasn't recommended since it includes other changes that are staged for next release and not just security fixes.

The alternative is this mess: https://github.com/zabbly/incus/commit/a72fd6337181d214c378ac1f888ab9dfc0fe28b7
