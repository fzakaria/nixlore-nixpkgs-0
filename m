From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Thu, 18 Sep 2025 17:54:57 +0000
Message-ID: <429810.c3308817695@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3308817695
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following build fine with jailbreaking, thus are simple upstream fix away from not being marked as broken:

[[🐧❌]](https://hydra.nixos.org/build/307516851) [haskellPackages.arbtt](https://hydra.nixos.org/eval/1818580?filter=haskellPackages.arbtt) @rvl
[[🐧❌]](https://hydra.nixos.org/build/307517077) [haskellPackages.binrep](https://hydra.nixos.org/eval/1818580?filter=haskellPackages.binrep) @raehik
[[🐧❌]](https://hydra.nixos.org/build/307611067) [haskellPackages.matrix-client](https://hydra.nixos.org/eval/1818580?filter=haskellPackages.matrix-client) @maralorn
[[🐧❌]](https://hydra.nixos.org/build/307520391) [haskellPackages.monad-bayes](https://hydra.nixos.org/eval/1818580?filter=haskellPackages.monad-bayes) @turion
[[🐧❌]](https://hydra.nixos.org/build/307656670) [haskellPackages.nvfetcher](https://hydra.nixos.org/eval/1818580?filter=haskellPackages.nvfetcher) @berberman
[[🐧❌]](https://hydra.nixos.org/build/307611198) [haskellPackages.patat](https://hydra.nixos.org/eval/1818580?filter=haskellPackages.patat) @dalpd
