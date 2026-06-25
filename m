From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-remote: fix nvr --version by replacing pkg_resources with importlib.metadata
Date: Thu, 25 Jun 2026 01:35:15 +0000
Message-ID: <535073.r4567185825@nixpkgs.nixlore.dev>
In-Reply-To: <535073@nixpkgs.nixlore.dev>
References: <535073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535073#pullrequestreview-4567185825
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks straightforward enough, and works for me locally.

Though looking at mhinz/neovim-remote#196, I may look at trying to migrate my (relatively limited) use of nvr over to native neovim.

Reviewed-by: edanaher <edanaher@users.noreply.github.com>
