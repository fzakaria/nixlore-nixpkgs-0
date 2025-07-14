From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.rocks-dev-nvim: skip tests for lua>=5.2
Date: Mon, 14 Jul 2025 16:17:27 +0000
Message-ID: <425126.r3016960609@nixpkgs.nixlore.dev>
In-Reply-To: <425126@nixpkgs.nixlore.dev>
References: <425126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425126#pullrequestreview-3016960609
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I guess the title needs to be updated?

LGTM. I'll push a release with a rockspec that only supports Lua 5.1 (for the whole rocks.nvim suite of plugins).

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
