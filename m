From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Thu, 14 Aug 2025 08:28:11 +0000
Message-ID: <429810.c3187468838@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3187468838
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cachix` (cc @domenkozar) and most `hercules-ci-*` are blocked on
- https://github.com/Soostone/katip/issues/155

Is it feasible to build and test that package with a downgraded Cabal as a workaround?
