From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Wed, 17 Sep 2025 06:40:02 +0000
Message-ID: <440410.c3301531281@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3301531281
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 25.11 schedule hasn’t posted yet, but I’d expect the freeze to be in around a month’s time.

The schedule is here: #443568

The freeze for release critical packages is the 2025-10-04, so in 2,5 weeks. The freeze for general breaking changes one month later. So I assume we do have ~6 weeks for both this and #440774. I think that means we can either do them in this haskell-updates cycle or the next?

tbh, I think it's **more** valuable to have this in **earlier** for any kind of feedback to get back to us *before* release, rather than have fewer changes in this cycle at once. So I'd vote to get this done ASAP.
