From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-devedition: 161.0b2 -> 162.0b4
Date: Mon, 30 Nov 2026 23:35:09 +0000
Message-ID: <595795.c7295294655@nixpkgs.nixlore.dev>
In-Reply-To: <595795@nixpkgs.nixlore.dev>
References: <595795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595795#issuecomment-7295294655
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't upgrade to nss 3.134 because even 161.0 isn't compatible.

Well, 162 requires it, so I guess I have to get creative if I don't want devedition to lag.

Sorry for the big nss diff; it's mostly whitespace changes, forced by nixfmt.
