From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add jalbum 37.7
Date: Sun, 20 Jul 2025 09:34:58 +0000
Message-ID: <426724.c3094394530@nixpkgs.nixlore.dev>
In-Reply-To: <426724@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724#issuecomment-3094394530
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to create a new PR, you can just use `git rebase`: https://git-scm.com/docs/git-rebase#_interactive_mode

In your original change to `maintainer-list.nix`, you removed whitespaces that were present before. You should just add yourself to the list.
