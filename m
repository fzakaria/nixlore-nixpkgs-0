From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Mon, 05 Oct 2026 20:30:08 +0000
Message-ID: <570322.c6002364873@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6002364873
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For that reason I would argue not to switch.

Makes sense to me, though I think neovim uses luajit (at least on Linux).

> Should I annotate the nix code to explain this?

That would be very helpful to make sure no one tries to bump it to lua5_6 in a few years.
