From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Fri, 05 Jun 2026 08:26:02 +0000
Message-ID: <521260.c4629595152@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4629595152
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [[🐧❗]](https://hydra.nixos.org/build/330641642) [haskellPackages.mpi-hs-store](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.mpi-hs-store) @sheepforce

Also actually an issue with `store` not building, not in `mpi-hs-store`. Should also be resolved via https://github.com/mgsloan/store/pull/184
