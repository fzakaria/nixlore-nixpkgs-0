From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init mergeEqualOptionBy
Date: Mon, 14 Oct 2024 21:50:36 +0000
Message-ID: <256475.c2412398259@nixpkgs.nixlore.dev>
In-Reply-To: <256475@nixpkgs.nixlore.dev>
References: <256475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256475#issuecomment-2412398259
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth you're right, we just need a type for packages using `mergeEqualOption` then, which I added now in #255086 but we can split that into a separate PR if that's preferrable.
> 
> In that case I don't have an immediate use-case for this PR, so we might hold off on merging it until someone does.

I don't see the harm in having this merged; otherwise it'll most likely rot and be forgotten in the sea of PRs tbh.
