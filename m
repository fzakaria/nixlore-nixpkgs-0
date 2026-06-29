From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Mon, 29 Jun 2026 21:15:41 +0000
Message-ID: <534657.rc3494750457@nixpkgs.nixlore.dev>
In-Reply-To: <534657.rc3494540897@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev> <534657.rc3494540897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3494750457
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CLAUDE.md b/CLAUDE.md
> @@ -0,0 +1 @@
> +AGENTS.md

"every proprietary agent" -- are we putting Anthropic in the same bucket as "every"? 
I think it's okay to special case certain vendors when they have a sizeable market share; in the same way that this is not a 1-way door. In the long future if Anthropic goes kapoot, we can delete the file.
