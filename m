From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: restrict darwin int ptr workaround to affected GHCs
Date: Mon, 22 Sep 2025 00:17:54 +0000
Message-ID: <444983.c3316376546@nixpkgs.nixlore.dev>
In-Reply-To: <444983@nixpkgs.nixlore.dev>
References: <444983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444983#issuecomment-3316376546
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `haskellPackages.cabal2nix` on `aarch64-darwin`. No clue what triggered the original issue though.
