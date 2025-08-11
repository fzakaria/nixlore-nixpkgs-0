From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] Pile of fixes for 2025-08-11
Date: Mon, 11 Aug 2025 21:11:16 +0000
Message-ID: <432805.c3176910384@nixpkgs.nixlore.dev>
In-Reply-To: <432805@nixpkgs.nixlore.dev>
References: <432805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432805#issuecomment-3176910384
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mbedtls got previously fixed in #358287 then that patch got dropped in #422290 which is being backported in #431199
> 
> @emilazy @trofi insufficient aarch64 testing?

I probably dropped the patch assuming that if it builds on `x86_64-linux` on `gcc-14` it should be fine. Sorry about that.
