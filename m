From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Fri, 26 Dec 2025 17:55:57 +0000
Message-ID: <462247.c3693172155@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3693172155
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ghc94`s build, but don't run.

I'm unsure about the patch for GHC 9.4, if we can't verify that it works. Should we postpone that until these run in the first place?
