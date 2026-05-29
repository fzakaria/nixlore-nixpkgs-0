From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-pairs: 0.4.1 -> 0.5.0
Date: Fri, 29 May 2026 13:51:26 +0000
Message-ID: <523577.c4575958538@nixpkgs.nixlore.dev>
In-Reply-To: <523577@nixpkgs.nixlore.dev>
References: <523577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523577#issuecomment-4575958538
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vimPlugins.blink-pairs` has a build failure on 26.05 that this solves, so backporting.

25.11 is still building ok, ~~and this commit doesn't apply cleanly there anyway, so skipping.~~
