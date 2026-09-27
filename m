From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 27 Sep 2026 15:41:46 +0000
Message-ID: <511229.c5857327128@nixpkgs.nixlore.dev>
In-Reply-To: <511229@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#issuecomment-5857327128
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann what branch should this target? Given 500+ rebuilds, this should go on staging, but right now testing it there isn't viable. Do we test on `haskell-updates`  but target `staging` or?
