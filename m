From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.neotest: neotest cannot find treesitter parsers after treesitter master -> main update
Date: Mon, 19 Jan 2026 15:35:18 +0000
Message-ID: <479333.c3768915430@nixpkgs.nixlore.dev>
In-Reply-To: <479333@nixpkgs.nixlore.dev>
References: <479333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479333#issuecomment-3768915430
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to avoid future regressions, could we interest you in running the tests in nixpkgs for neotest ? There are examples like https://github.com/NixOS/nixpkgs/blob/55200bcac3191153d46af97ecd446520c03ea32a/pkgs/development/lua-modules/overrides.nix#L1005
