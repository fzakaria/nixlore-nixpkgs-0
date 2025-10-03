From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-desktop: 9 -> 10
Date: Fri, 03 Oct 2025 21:08:36 +0000
Message-ID: <443655.r3300960107@nixpkgs.nixlore.dev>
In-Reply-To: <443655@nixpkgs.nixlore.dev>
References: <443655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443655#pullrequestreview-3300960107
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think I'd rather break `tetrio-plus` than keep things as-is.

like you already said, `tetrio-desktop` itself _requires_ you to update to continue playing, so this PR is an improvement either way.

(note: you _can_ kind of play.. "in browser" _inside_ tetrio desktop (?) but it has terrible performance and defeats the purpose of a desktop app)

Reviewed-by: jemand771 <jemand771@users.noreply.github.com>
