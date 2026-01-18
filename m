From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 19:59:35 +0000
Message-ID: <480516.c3765686521@nixpkgs.nixlore.dev>
In-Reply-To: <480516@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#issuecomment-3765686521
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to revert to previous method, because dependencies were not converted to plugins, and doing it in the generated file wouldn't be a good approach
