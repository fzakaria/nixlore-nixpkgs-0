From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gensim: fix build with python 3.14
Date: Wed, 15 Jul 2026 08:13:22 +0000
Message-ID: <541782.r4702189468@nixpkgs.nixlore.dev>
In-Reply-To: <541782@nixpkgs.nixlore.dev>
References: <541782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541782#pullrequestreview-4702189468
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

natasha failure is due to yargy faling to build. Hydra currently failing to build yargy https://hydra.nixos.org/build/337045397. No regression.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
