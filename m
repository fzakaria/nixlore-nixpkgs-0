From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Sun, 12 Apr 2026 15:31:40 +0000
Message-ID: <439323.c4231821252@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-4231821252
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As things stand I think 9.6 should be the next major version we remove (wasn't a very good version anyways), though our old friend Elm depends on that at the moment unfortunately.

Right. According to our policy, we can only remove 9.6 once we updated the default version to 9.12 anyway, so certainly not for 26.05.

I understand everything else you wrote essentially as an approval of this PR.
