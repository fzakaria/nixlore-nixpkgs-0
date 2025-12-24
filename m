From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 24 Dec 2025 05:19:31 +0000
Message-ID: <470883.c3688714138@nixpkgs.nixlore.dev>
In-Reply-To: <470883@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#issuecomment-3688714138
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running this for a while now. It's functioning, as expected. Obviously upstream made decisions that leave configs / features in a state of migration. But, we shouldn't hold it hostage from updating. I think the only real blockers here from comments remaining might be the `lib > builtins` suggestion. There are still several long term / refactoring changes that can be made after the switch.
