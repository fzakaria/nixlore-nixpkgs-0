From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.native-bignum: exclude recurseForDerivations
Date: Fri, 05 Sep 2025 08:58:33 +0000
Message-ID: <440347.c3257606192@nixpkgs.nixlore.dev>
In-Reply-To: <440347@nixpkgs.nixlore.dev>
References: <440347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440347#issuecomment-3257606192
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does a modification to release-haskell.nix need a merge to master and a backport? Don’t we just use that file on the haskell-updates branch?
