From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.28.2 -> 0.29.0
Date: Fri, 25 Jul 2025 13:05:04 +0000
Message-ID: <428313.c3117728148@nixpkgs.nixlore.dev>
In-Reply-To: <428313@nixpkgs.nixlore.dev>
References: <428313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428313#issuecomment-3117728148
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, how's the native build coming along, any status?

Edit: oh yeah this PR https://github.com/NixOS/nixpkgs/pull/404324 was supposed to introduce that. But it had an annoying bug on darwin. Can't we decide to just not do a native build on darwin if we don't want to support it?
