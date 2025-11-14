From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: 0-unstable-2025-07-23 -> 0-unstable-2025-11-12
Date: Fri, 14 Nov 2025 15:04:38 +0000
Message-ID: <461481.r3465367218@nixpkgs.nixlore.dev>
In-Reply-To: <461481@nixpkgs.nixlore.dev>
References: <461481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461481#pullrequestreview-3465367218
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wonder if we should try bumping the eigen version? It seems these changes are related to allowing builds for 4.x or 5.x.

This package should also probably be moved to by-name, mostly so I can automatically merge these via the bot when they come in.

Reviewed-by: Wulfsta <Wulfsta@users.noreply.github.com>
