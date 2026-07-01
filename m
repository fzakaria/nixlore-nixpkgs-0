From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 01 Jul 2026 18:05:27 +0000
Message-ID: <534657.rc3508117251@nixpkgs.nixlore.dev>
In-Reply-To: <534657.rc3494540897@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev> <534657.rc3494540897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3508117251
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CLAUDE.md b/CLAUDE.md
> @@ -0,0 +1 @@
> +AGENTS.md

we could just patch the nixpkgs `claude-code` derivation to respect AGENTS.md.
