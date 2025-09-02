From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Tue, 02 Sep 2025 08:14:54 +0000
Message-ID: <439323.c3244279987@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-3244279987
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That release series doesn't really have a “finished” version yet where all the mayor regressions have been addressed

*If* we want to put something like that into the policy, how could we word it? Is there a way to determine whether a version is "finished"?

One way to do it would be to essentially say "we'll keep all minor versions for GHC major versions that are still under active development" or so?
