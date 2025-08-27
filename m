From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: require GitHub handle (documentation)
Date: Wed, 27 Aug 2025 15:56:59 +0000
Message-ID: <437469.r3160529912@nixpkgs.nixlore.dev>
In-Reply-To: <437469@nixpkgs.nixlore.dev>
References: <437469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437469#pullrequestreview-3160529912
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I believe we also have some contributing docs that explicitly state a GitHub account is _not_ required (to be a maintainer? contributor? I can't recall). If we're now enforcing that the attribute is set, we should rephrase that to avoid confusion.
> -- https://github.com/NixOS/nixpkgs/pull/437085#pullrequestreview-3160394716

The note I was thinking of was: https://github.com/NixOS/nixpkgs/blob/422a2b5b9d3f22d72fd1c260759ee15054dd3b7b/CONTRIBUTING.md?plain=1#L6-L7

...From the start of `CONTRIBUTING.md`.

That's still correct, even after this and #437085; you don't need to be a maintainer to contribute. Although, I wonder if it should now have a caveat, for clarity?

Regardless, that's tangential. _This_ PR is about the maintainer docs, not contributing in general.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
