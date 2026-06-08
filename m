From: "rkochar" <rkochar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coop-nvim: init at 0-unstable-2026-04-20
Date: Mon, 08 Jun 2026 16:02:29 +0000
Message-ID: <529266.c4650890780@nixpkgs.nixlore.dev>
In-Reply-To: <529266@nixpkgs.nixlore.dev>
References: <529266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529266#issuecomment-4650890780
X-GitHub-Login: rkochar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it can ! `nix run /home/teto/nixpkgs#luarocks-packages-updater -- --debug DEBUG add coop.nvim` worked fine here. And agreed with marc, this should be packaged via lua. You might end up reverting this as part of the PR. Cool it support rocks.nvim in README !

This worked, have made the revert and changes as requested. Could you please check if it is correct?
