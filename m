From: "asumbek" <asumbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel{,-language-server}: stop setting default `STEEL_HOME`
Date: Fri, 24 Jul 2026 20:12:23 +0000
Message-ID: <539326.c5073942243@nixpkgs.nixlore.dev>
In-Reply-To: <539326@nixpkgs.nixlore.dev>
References: <539326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539326#issuecomment-5073942243
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe use `STEEL_SEARCH_PATHS` that points to `$out/lib/steel/cogs`?
