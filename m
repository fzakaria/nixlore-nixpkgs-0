From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: 3.0 -> 4.2 (2025.1), render using mkdocs
Date: Mon, 04 Aug 2025 19:30:40 +0000
Message-ID: <431002.r3085502389@nixpkgs.nixlore.dev>
In-Reply-To: <431002@nixpkgs.nixlore.dev>
References: <431002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431002#pullrequestreview-3085502389
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi @felbinger , thanks for the update/changes, good idea!
Everything LGTM! Builds as expected. 
One minor trade-off I see is that users won't be able to choose a different theme for building the docs unless they explicitly override the package. That said, I do think that the practical benefits outweigh the tradeoffs here.

Reviewed-by: shard77 <shard77@users.noreply.github.com>
