From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-static: patch to use ram over memory
Date: Thu, 13 Aug 2026 08:20:56 +0000
Message-ID: <552197.c5277851805@nixpkgs.nixlore.dev>
In-Reply-To: <552197@nixpkgs.nixlore.dev>
References: <552197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552197#issuecomment-5277851805
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hoauth2 for example already has a crypton 1.1 compatible version in Hackage, so we should aim to bump the package set again once https://github.com/commercialhaskell/all-cabal-hashes/issues/23 is resolved.
