From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Tue, 03 Feb 2026 14:23:08 +0000
Message-ID: <485846.r3745349357@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#pullrequestreview-3745349357
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM and tested (the type checks even work with my neovim), thank you!

I agree with @mdaniels5757 that it would be good to pin this to node 24 (even better would be if GitHub actions would use the node version from Nix, but oh well)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
