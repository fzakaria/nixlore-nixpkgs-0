From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Fri, 08 Aug 2025 18:16:14 +0000
Message-ID: <432035.c3168928643@nixpkgs.nixlore.dev>
In-Reply-To: <432035@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#issuecomment-3168928643
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I was looking into packaging this myself.

I _think_ we maybe able to swap out its bundled node for `nodejs_22`. But it's bundled `rg` appears to be a fork.
