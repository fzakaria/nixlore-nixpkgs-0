From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Thu, 09 Apr 2026 18:41:21 +0000
Message-ID: <504509.c4216594788@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4216594788
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This branch is in good shape now. Hydra still has a few builds queued, but most of them build fine manually. I don't see any maintained packages failing anymore. I'm running `unbreak.nu` right now and will probably mark-as-broken and merge tomorrow.

(I do plan to get #508035 in before merge as well, just waiting for builds on some other platforms to finish)
