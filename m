From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-middleware-csp: jailbreak & unbreak
Date: Tue, 09 Jun 2026 15:13:31 +0000
Message-ID: <529859.c4661199400@nixpkgs.nixlore.dev>
In-Reply-To: <529859@nixpkgs.nixlore.dev>
References: <529859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529859#issuecomment-4661199400
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since hackage-packages.nix is generated automatically and updated in bulk and generated automatically, we can't merge this change.

I suspect the desired update is already part of #521260, so you could test whether this package already builds correctly on the `haskell-updates` branch.
