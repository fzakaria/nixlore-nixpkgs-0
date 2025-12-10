From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "maintainers: drop edwtjo"
Date: Wed, 10 Dec 2025 08:56:03 +0000
Message-ID: <469425.r3561410249@nixpkgs.nixlore.dev>
In-Reply-To: <469425@nixpkgs.nixlore.dev>
References: <469425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469425#pullrequestreview-3561410249
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

required:

Please use the commit message of `git revert` - you can then change it to "partial" in the body. But having the commit hash in the subject line is not really helpful and not how reverts are done.

Please also specify a *reason* for the partial revert in the commit message body. IIUC, you intend to be *more* active as a maintainer in the future, correct?
