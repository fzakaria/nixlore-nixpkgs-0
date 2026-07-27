From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smux: 0.4.0 -> 0.6.0
Date: Mon, 27 Jul 2026 16:25:31 +0000
Message-ID: <542258.c5093931448@nixpkgs.nixlore.dev>
In-Reply-To: <542258@nixpkgs.nixlore.dev>
References: <542258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542258#issuecomment-5093931448
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 0.6.0, which was released today — same routine as before, packaging the latest release directly since the PR hadn't been picked up yet. Built and verified on aarch64-darwin: binary reports 0.6.0, 19 man1 pages (including the new smux-list-repos.1) plus smux-config.5, zsh completion, and the tmux/fzf/zoxide PATH wrapper. nixfmt clean.
