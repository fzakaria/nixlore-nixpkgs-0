From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: add pname and version, also move to by-name
Date: Fri, 13 Feb 2026 10:46:55 +0000
Message-ID: <482978.r3796589832@nixpkgs.nixlore.dev>
In-Reply-To: <482978@nixpkgs.nixlore.dev>
References: <482978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482978#pullrequestreview-3796589832
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like this PR, the rest is rambling.

I am generally a bit sceptical about cabal2nix /= haskellPackages.cabal2nix we have that situation for various packages and I think it leads to confusion. But I don’t necessarily have a better idea.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
