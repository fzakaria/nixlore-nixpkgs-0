From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 48.0.1 -> 49.0.2
Date: Wed, 07 Oct 2026 20:04:36 +0000
Message-ID: <567149.r5447690967@nixpkgs.nixlore.dev>
In-Reply-To: <567149@nixpkgs.nixlore.dev>
References: <567149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567149#pullrequestreview-5447690967
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff looks good, and i can build and test some wasi programs with this on x86_64-linux. seems fine to me.

it'd be nice to backport some form of this for all these GHSAs, but idk if there's a good way to do that with these major version upgrades.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
