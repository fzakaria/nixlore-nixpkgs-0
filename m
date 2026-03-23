From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsCross.ghcjs.ghc: fix rts/Types.h missing for GHC >= 9.12.3
Date: Mon, 23 Mar 2026 09:45:24 +0000
Message-ID: <502348.c4109294766@nixpkgs.nixlore.dev>
In-Reply-To: <502348@nixpkgs.nixlore.dev>
References: <502348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502348#issuecomment-4109294766
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I also tested this by rebasing on haskell-updates, but merging into master makes sense, I think. I haven't tried 9.14.1 yet.
