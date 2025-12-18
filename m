From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] vimPlugins: adjust nvim-treesitter dependencies
Date: Thu, 18 Dec 2025 23:09:49 +0000
Message-ID: <472194.c3672645272@nixpkgs.nixlore.dev>
In-Reply-To: <472194@nixpkgs.nixlore.dev>
References: <472194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472194#issuecomment-3672645272
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `nvim-nu` https://github.com/search?q=repo%3ALhKipp%2Fnvim-nu%20tree&type=code it doesn't ever directly use `nvim-treesitter` so I'm assuming they just need the parser to go with the queries in the repo.
