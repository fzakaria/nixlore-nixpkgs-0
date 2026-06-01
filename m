From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.difftastic-nvim: init at 0.0.9
Date: Mon, 01 Jun 2026 16:11:30 +0000
Message-ID: <526605.c4594384052@nixpkgs.nixlore.dev>
In-Reply-To: <526605@nixpkgs.nixlore.dev>
References: <526605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526605#issuecomment-4594384052
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

difftastic-nvim is one plugin that benefits from being packaged in nixpkgs. It relies on treesitter which is an unstable ecosystem, would be nice to look into running the tests to help detect errors on the next update.
