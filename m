From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcx: 2025.10.27 -> 2025.11.16
Date: Sun, 16 Nov 2025 21:59:47 +0000
Message-ID: <462383.r3470528033@nixpkgs.nixlore.dev>
In-Reply-To: <462383@nixpkgs.nixlore.dev>
References: <462383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462383#pullrequestreview-3470528033
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given the new `--no-updater` flag it may be a good idea to wrap the binary and add it as a launch param and then expose it as a enabled by default override, other than that LGTM.

Reviewed-by: ShyAssassin <ShyAssassin@users.noreply.github.com>
