From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrserver: unpin buildGoModule
Date: Mon, 05 Oct 2026 09:30:30 +0000
Message-ID: <570374.r5412497945@nixpkgs.nixlore.dev>
In-Reply-To: <570374@nixpkgs.nixlore.dev>
References: <570374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570374#pullrequestreview-5412497945
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi! It was chosen because otherwise the package couldn't be built on macOS (I don't remember the exact reason; afaik it was something with sockets).

Thanks for updating; I've tested it on macOS and it's fine.

Reviewed-by: r4v3n6101 <r4v3n6101@users.noreply.github.com>
