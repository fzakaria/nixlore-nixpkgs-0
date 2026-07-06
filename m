From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Mon, 06 Jul 2026 04:42:27 +0000
Message-ID: <534657.rc3526450297@nixpkgs.nixlore.dev>
In-Reply-To: <534657.rc3494540897@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev> <534657.rc3494540897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3526450297
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CLAUDE.md b/CLAUDE.md
> @@ -0,0 +1 @@
> +AGENTS.md

[don't worry i know](https://github.com/NixOS/nixpkgs/pull/505479). but a lot of the time you actually can just `s/CLAUDE.md/AGENTS.md/g` across the whole binary and it does just work -- especially with the strings being the same length like that.
