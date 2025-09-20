From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.opencv: fix eval with allowBroken
Date: Sat, 20 Sep 2025 16:51:44 +0000
Message-ID: <439777.c3315101731@nixpkgs.nixlore.dev>
In-Reply-To: <439777@nixpkgs.nixlore.dev>
References: <439777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439777#issuecomment-3315101731
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we just backport latest `cabal2nix-unstable` to stable and run that, @sternenseemann? Or would that have unintended side-effects?
