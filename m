From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20260202 -> 2025-final
Date: Wed, 11 Mar 2026 10:20:55 +0000
Message-ID: <495954.c4038091655@nixpkgs.nixlore.dev>
In-Reply-To: <495954@nixpkgs.nixlore.dev>
References: <495954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495954#issuecomment-4038091655
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'll keep that in mind in case I open another update PR in the future (which is likely since I'm looking into LaTeX accessibility, which often requires the most-recent LaTeX releases)
> 
> It sounds like it's time to add a `texliveUnstable` that we can update monthly. As soon as I figure how to generate efficiently a 'tlpdb-updates.nix' with only the differences with the existing tlpdb.nix.

Yes, that sounds like it would be great for someone like me who might want more frequent update.
