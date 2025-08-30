From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vimPlugins: remove `buildVimPlugin` from overrides.nix
Date: Sat, 30 Aug 2025 20:30:57 +0000
Message-ID: <438708.rc2312096712@nixpkgs.nixlore.dev>
In-Reply-To: <438708.patch.cfe8e54c1b77@nixpkgs.nixlore.dev>
References: <438708@nixpkgs.nixlore.dev> <438708.patch.cfe8e54c1b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438708#discussion_r2312096712
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fzf-wrapper/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fzf-wrapper/default.nix

Is this a name change? It was `fzfWrapper` but your directory is named `fzf-wrapper`.
