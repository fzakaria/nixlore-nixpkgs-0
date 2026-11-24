From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.network: skip flaky ResourceVanished test
Date: Tue, 24 Nov 2026 09:27:31 +0000
Message-ID: <592097.c7127439760@nixpkgs.nixlore.dev>
In-Reply-To: <592097@nixpkgs.nixlore.dev>
References: <592097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592097#issuecomment-7127439760
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently fixed in 3.2.14.0, so we can revert this after the next Stackage bump.
