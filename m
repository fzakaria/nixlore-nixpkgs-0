From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: fix update.sh
Date: Sat, 23 Aug 2025 17:13:41 +0000
Message-ID: <436230.c3217184317@nixpkgs.nixlore.dev>
In-Reply-To: <436230@nixpkgs.nixlore.dev>
References: <436230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436230#issuecomment-3217184317
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `nix hash convert` subcommand has been available for a long time. What version of Nix are you on (what's the output of `nix --version`)?

It might be that I used lix which caused the error, but I think the script should minimize dependencies as much as possible, since both methods achieve the same result
