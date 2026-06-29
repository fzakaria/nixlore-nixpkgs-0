From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Mon, 29 Jun 2026 23:30:39 +0000
Message-ID: <534657.rc3495271635@nixpkgs.nixlore.dev>
In-Reply-To: <534657.rc3494540897@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev> <534657.rc3494540897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3495271635
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CLAUDE.md b/CLAUDE.md
> @@ -0,0 +1 @@
> +AGENTS.md

> It's a temporary evil until we get better support from Anthropic--at which time we should remove the kludge.

Isn't this still implicitly supporting their cause (branding)?  We expect editors to read `.editorconfig`.  If they don't, it's up to users to adjust accordingly.
