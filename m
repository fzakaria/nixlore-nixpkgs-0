From: "LQR471814" <LQR471814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix runtime crashes
Date: Mon, 14 Sep 2026 00:24:38 +0000
Message-ID: <562609.c5657366076@nixpkgs.nixlore.dev>
In-Reply-To: <562609@nixpkgs.nixlore.dev>
References: <562609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562609#issuecomment-5657366076
X-GitHub-Login: LQR471814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't particularly like doing it this way, but I'm not against it if it makes more printers work.
> 
> Would there be potential to remove/simplify a lot of the wrapping and patching that we're currently doing?

Perhaps, if we wrap the whole thing into an FHS, I'll give that a shot.
