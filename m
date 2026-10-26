From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rustls-ffi: 0.15.6 -> 0.15.7
Date: Mon, 26 Oct 2026 20:02:53 +0000
Message-ID: <579362.r5658222973@nixpkgs.nixlore.dev>
In-Reply-To: <579362@nixpkgs.nixlore.dev>
References: <579362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579362#pullrequestreview-5658222973
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `rustls-ffi.tests` fine on the three major platforms

@cpu fyi, as the maintainer you can comment `@NixOS/nixpkgs-merge-bot merge` on these backports and automation should automatically queue it up within a couple minutes (as indicated by the blue "merge-bot eligible" label). though i assume lesuisse and other committers are happy to merge as well, that might be a little faster in general :3

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
