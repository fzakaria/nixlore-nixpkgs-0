From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc{948,967,984,9102,9103,9121,9122}: backport patches for LLVM support
Date: Sun, 07 Sep 2025 16:43:25 +0000
Message-ID: <440774.c3263897261@nixpkgs.nixlore.dev>
In-Reply-To: <440774@nixpkgs.nixlore.dev>
References: <440774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440774#issuecomment-3263897261
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd merge them as soon as we have another rebuild coming up. Either after it lands or before, if a hackage bump causes another rebuild (I think it has twice in a row now...).
