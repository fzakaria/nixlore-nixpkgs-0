From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: migrate packages to by-name
Date: Wed, 28 Jan 2026 16:28:05 +0000
Message-ID: <484768.c3812319461@nixpkgs.nixlore.dev>
In-Reply-To: <484768@nixpkgs.nixlore.dev>
References: <484768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484768#issuecomment-3812319461
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't do these sorts of PRs that lump unrelated packages together. A GTK2/3 web browser has nothing to do with an ncurses calculator, which has nothing to do with a Matrix reverse proxy.

I request that the changes to Pale Moon be extracted into their own PR, so I can properly review the changes that affect the packages that I maintain. Thanks.
