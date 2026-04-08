From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Drop versions 2.32 and 2.33
Date: Wed, 08 Apr 2026 16:29:23 +0000
Message-ID: <505787.c4207823134@nixpkgs.nixlore.dev>
In-Reply-To: <505787@nixpkgs.nixlore.dev>
References: <505787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505787#issuecomment-4207823134
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kinda wish this PR added a `throw` alias, much like the previous Nix releases that are incrementally removed. It's a better error than having to wonder why your specific Nix version suddenly disappeared.
