From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "treewide: drop usage of nixfmt-rfc-style alias"
Date: Wed, 13 Aug 2025 17:50:33 +0000
Message-ID: <433437.r3117108462@nixpkgs.nixlore.dev>
In-Reply-To: <433437@nixpkgs.nixlore.dev>
References: <433437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433437#pullrequestreview-3117108462
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There are probably a few individual cases of documentation that could refer to "nixfmt" the project instead of `nixfmt` thhe package.

But those should be considered individually, and as a whole this should definitely be reverted for now.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
