From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.mkDerivation: convert any/all cabal files to unix nls
Date: Sun, 28 Sep 2025 14:37:47 +0000
Message-ID: <446922.r3276861451@nixpkgs.nixlore.dev>
In-Reply-To: <446922@nixpkgs.nixlore.dev>
References: <446922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446922#pullrequestreview-3276861451
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this potentially fail if there is *no* cabal file in that directory? Is that even possible?
