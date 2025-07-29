From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: drop weird LFS64 hacks
Date: Tue, 29 Jul 2025 07:58:27 +0000
Message-ID: <427411.c3131154162@nixpkgs.nixlore.dev>
In-Reply-To: <427411@nixpkgs.nixlore.dev>
References: <427411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427411#issuecomment-3131154162
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the reason is Gentoo had it in 2015: https://github.com/gentoo/gentoo/blob/56bd759df1d0c750a065b8c845e93d5dfa6b549d/dev-db/sqlite/sqlite-3.8.10.1.ebuild#L147-L155
