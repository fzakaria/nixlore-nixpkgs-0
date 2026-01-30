From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Fri, 30 Jan 2026 14:23:11 +0000
Message-ID: <478074.c3824034285@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#issuecomment-3824034285
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe we should use `pythonRelaxDeps` to unbreak pretix-banktool?
> 
> Have you checked for API breakage before suggesting that?

I did a quick check by reading the source code and left my findings in https://github.com/pretix/pretix-banktool/issues/13#issuecomment-3824029303 (might be interesting not just to NixOS).
