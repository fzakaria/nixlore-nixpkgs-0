From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.pure-lua -> vimPlugins.moonlight
Date: Mon, 17 Nov 2025 09:08:01 +0000
Message-ID: <462405.rc2533276335@nixpkgs.nixlore.dev>
In-Reply-To: <462405.patch.d1a742be03a3@nixpkgs.nixlore.dev>
References: <462405@nixpkgs.nixlore.dev> <462405.patch.d1a742be03a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462405#discussion_r2533276335
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1008,7 +1008,7 @@ https://github.com/GnikDroy/projections.nvim/,HEAD,
>  https://github.com/kevinhwang91/promise-async/,HEAD,
>  https://github.com/frigoeu/psc-ide-vim/,,
>  https://github.com/Shougo/pum.vim/,HEAD,
> -https://github.com/shaunsingh/moonlight.nvim/,,pure-lua
> +https://github.com/shaunsingh/moonlight.nvim/,,

Also, PR title should be `vimPlugins.pure-lua -> vimPlugins.moonlight-nvim` now
