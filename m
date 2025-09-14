From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sun, 14 Sep 2025 18:12:46 +0000
Message-ID: <440410.r3222310162@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#pullrequestreview-3222310162
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems okay to me from a Darwin POV, at least, and of course would reduce the complexity and testing burden of https://github.com/NixOS/nixpkgs/pull/440774. Tweaking the bootstrap further seems like a potentially good idea, but can be done later.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
