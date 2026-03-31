From: "sebastian-zm" <sebastian-zm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: exclude links/ from checkedAt cleanup
Date: Tue, 31 Mar 2026 16:55:42 +0000
Message-ID: <501300.c4164054730@nixpkgs.nixlore.dev>
In-Reply-To: <501300@nixpkgs.nixlore.dev>
References: <501300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501300#issuecomment-4164054730
X-GitHub-Login: sebastian-zm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was actually interested in this because I faced these errors when building AIRI's nix flake. In this case it has apparently been fixed downstream for me thanks to https://github.com/moeru-ai/airi/pull/1459 so idk if this still matters? I'll keep the PR up if you are interested in it though.
