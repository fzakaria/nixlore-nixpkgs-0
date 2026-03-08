From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.29 -> LTS 24.32
Date: Sun, 08 Mar 2026 10:57:13 +0000
Message-ID: <493468.c4018835862@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468#issuecomment-4018835862
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

web3/haskcoin stuff is broken because of https://github.com/jprupp/secp256k1-haskell/issues/50, looks like an easy to patch issue if anyone is interested in picking that up, maybe @hellwolf?
