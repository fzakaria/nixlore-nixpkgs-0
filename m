From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unconditionally apply GHC patches waiting on upstream developments
Date: Tue, 13 Jan 2026 21:35:54 +0000
Message-ID: <455401.c3746674170@nixpkgs.nixlore.dev>
In-Reply-To: <455401@nixpkgs.nixlore.dev>
References: <455401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455401#issuecomment-3746674170
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow all of them have conflicts on earlier GHC.
 This went undetected because I was always using `ghc910` or `ghc912` for cross builds
https://github.com/NixOS/nixpkgs/pull/479828
