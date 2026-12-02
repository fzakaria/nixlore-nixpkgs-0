From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: drop obsolete async_posix.h musl patch
Date: Wed, 02 Dec 2026 02:02:42 +0000
Message-ID: <593934.r6143554374@nixpkgs.nixlore.dev>
In-Reply-To: <593934@nixpkgs.nixlore.dev>
References: <593934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593934#pullrequestreview-6143554374
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `pkgs{Musl,Static}.openssl_{3_5,4_1}` on {x86_64,aarch64}-linux. all seems fine. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
