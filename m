From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] [haskell-updates] ghc: 9.8.4 -> 9.10.2 / stackage LTS 23.27 -> LTS 24.2
Date: Mon, 28 Jul 2025 23:01:59 +0000
Message-ID: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/haskell The question is whether we want to do this right away. We could in theory do a (few?) hackage only bumps. Then we'd at least hit the Cabal 3.14 -> 3.16 upgrade independently.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429212
base-commit: 44ee8194871d5fb0304147955441c0e91b81dc2b
