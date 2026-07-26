From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.jose-jwt: use crypton 1.1 and ram
Date: Sun, 26 Jul 2026 14:39:13 +0000
Message-ID: <545887.r4781965586@nixpkgs.nixlore.dev>
In-Reply-To: <545887@nixpkgs.nixlore.dev>
References: <545887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545887#pullrequestreview-4781965586
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems okay, overriding the inputs may be nice though we could also just bump Hackage now since 0.11 was released an hour ago or so (may need to wait for all-cabal-hashes to update).

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
