From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: 0.2.0 -> 0.3.0
Date: Tue, 12 May 2026 10:59:46 +0000
Message-ID: <509861.c4429820675@nixpkgs.nixlore.dev>
In-Reply-To: <509861@nixpkgs.nixlore.dev>
References: <509861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509861#issuecomment-4429820675
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think as of this regreet now requires `services.accounts-daemon.enable = true` otherwise you just get a white screen
https://github.com/rharish101/ReGreet/issues/155
