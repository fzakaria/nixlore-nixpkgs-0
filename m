From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovim: symlink treesitter grammars in the wrapper
Date: Sun, 18 Jan 2026 16:26:29 +0000
Message-ID: <479049.c3765463201@nixpkgs.nixlore.dev>
In-Reply-To: <479049@nixpkgs.nixlore.dev>
References: <479049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479049#issuecomment-3765463201
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surprisingly, derivations from that file didn't change after this PR.

You only changed passthru :smile_cat: This is as expected (but, to be fair, surprising without that context, and there was a chance it could have affected at least the pkgs.neovim drv)
