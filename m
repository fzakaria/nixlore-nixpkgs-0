From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: patch `tail` printing too few lines
Date: Sat, 01 Nov 2025 19:19:10 +0000
Message-ID: <457547.c3476695317@nixpkgs.nixlore.dev>
In-Reply-To: <457547@nixpkgs.nixlore.dev>
References: <457547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457547#issuecomment-3476695317
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please include 3 more patches to address cp slowdown with ZFS with compression, more [details](https://github.com/coreutils/coreutils/issues/122) ?

https://github.com/coreutils/coreutils/commit/231cc20195294c9774ab68f523dd06059f4b0a5c
https://github.com/coreutils/coreutils/commit/64b8fdb5b4767e0f833486507c3eae46ed1b40f8
https://github.com/coreutils/coreutils/commit/2c5754649e08a664f3d43f7bc1df08f498bc1554

Thanks!
