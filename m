From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mcp-server-*: 2.5.0 -> 2.6.0
Date: Sun, 29 Nov 2026 16:54:19 +0000
Message-ID: <595112.r6103849930@nixpkgs.nixlore.dev>
In-Reply-To: <595112@nixpkgs.nixlore.dev>
References: <595112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595112#pullrequestreview-6103849930
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please consider upgrading all the MCP servers, similar to what was done here: https://github.com/NixOS/nixpkgs/pull/590068

These servers are all using the same `src`, this is the reason why I believe it's better to upgrade them all at once.
