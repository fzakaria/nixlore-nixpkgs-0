From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: unbreak
Date: Mon, 19 Jan 2026 13:39:35 +0000
Message-ID: <477651.c3768393415@nixpkgs.nixlore.dev>
In-Reply-To: <477651@nixpkgs.nixlore.dev>
References: <477651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477651#issuecomment-3768393415
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I have done so in order to have an easier migration.

> We probably shouldn't specify treesitter version if a plugin supports both of them

Fair enough. I think `nvim-treesitter-textobjects` is special enough to have entertained the thought, but it is more churn.
