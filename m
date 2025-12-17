From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: move the haskell specific logic into haskell
Date: Wed, 17 Dec 2025 10:09:40 +0000
Message-ID: <471148.c3664626416@nixpkgs.nixlore.dev>
In-Reply-To: <471148@nixpkgs.nixlore.dev>
References: <471148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471148#issuecomment-3664626416
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't solve any of the existing problems the construction has, but exposes a nonsensical attribute set to users. Don't think this is a good idea.
