From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] openssl: drop obsolete async_posix.h musl patch
Date: Wed, 02 Dec 2026 23:31:47 +0000
Message-ID: <596843.r6160954612@nixpkgs.nixlore.dev>
In-Reply-To: <596843@nixpkgs.nixlore.dev>
References: <596843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596843#pullrequestreview-6160954612
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `pkgs{Musl,Static}.openssl_{3_5,4_1}` just fine on {x86_64,aarch64}-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
