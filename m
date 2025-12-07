From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifstate: 2.2.2 -> 2.2.3
Date: Sun, 07 Dec 2025 14:31:00 +0000
Message-ID: <467618.c3622230627@nixpkgs.nixlore.dev>
In-Reply-To: <467618@nixpkgs.nixlore.dev>
References: <467618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467618#issuecomment-3622230627
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Manual backport: https://github.com/NixOS/nixpkgs/pull/468658

I just made an automatic one, by re-triggering the backport bot. The reason it failed before was that 25.11 was on 2.2.1, but with #467530 merged that's no longer a concern.  So I retriggered the bot because you can merge the automatic ones, but not the manual ones :).
