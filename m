From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.packages.ghc914.haskell-debugger: fix compilation
Date: Wed, 11 Mar 2026 11:53:21 +0000
Message-ID: <496489.c4038700255@nixpkgs.nixlore.dev>
In-Reply-To: <496489@nixpkgs.nixlore.dev>
References: <496489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496489#issuecomment-4038700255
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this reason it would not show up in maintained on its own. You can add a job via `versionedCompilerJobs` for just GHC 9.14.
