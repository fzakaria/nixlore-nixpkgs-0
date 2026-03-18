From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] haskellPackages: stackage LTS 24.32 -> LTS 24.34
Date: Wed, 18 Mar 2026 21:07:05 +0000
Message-ID: <500056.c4085582757@nixpkgs.nixlore.dev>
In-Reply-To: <500056@nixpkgs.nixlore.dev>
References: <500056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500056#issuecomment-4085582757
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/haskell This PR should be ready. I'm planning on merging tomorrow pending some of the queued builds finish. You may want to look over some of the more interesting commits here.
> 
> For the next rotation which is @maralorn, I believe, it may be interesting to pursue an upgrade to Stackage Nightly though I'm not sure whether it's feasible already.

Looks tempting, as the delays due to 9.12.x bugs made nightly have lots of time to mature to the point it even has more packages building than LTS

3427 https://www.stackage.org/lts-24.34 
3449 https://www.stackage.org/nightly-2026-03-18
