From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Fix regression in unregisterised builds
Date: Sat, 07 Feb 2026 17:19:12 +0000
Message-ID: <487958.c3864889627@nixpkgs.nixlore.dev>
In-Reply-To: <487958@nixpkgs.nixlore.dev>
References: <487958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487958#issuecomment-3864889627
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you get a minute, it would be interesting to check whether upstream has already looked into fixing the C output for later versions of GHC.

This is a good point, as we may want the same fix for some of the Hadrian-based GHCs, which I have not yet looked into.
