From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luafilesystem: 1.8.0 -> 1.9.0
Date: Fri, 30 Jan 2026 14:39:45 +0000
Message-ID: <484662.c3824107321@nixpkgs.nixlore.dev>
In-Reply-To: <484662@nixpkgs.nixlore.dev>
References: <484662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484662#issuecomment-3824107321
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pulled out the Lua 5.5 fix into #485353, which targets `staging`, as it rebuilds all the Lua 5.5 packages.
Marking this PR as draft for now. We can merge it when #485353 lands in `master`.
