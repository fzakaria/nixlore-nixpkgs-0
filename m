From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim[-unwrapped]: 0.12.0 -> 0.12.1
Date: Mon, 06 Apr 2026 17:29:10 +0000
Message-ID: <507289.c4193852898@nixpkgs.nixlore.dev>
In-Reply-To: <507289@nixpkgs.nixlore.dev>
References: <507289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507289#issuecomment-4193852898
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `haskell-tools-nvim` failure on aarch64-darwin is weird - `3` is the default log level (`vim.log.levels.WARN`) and should be valid.
