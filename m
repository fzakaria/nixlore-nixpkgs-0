From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects-legacy: init at 0-unstable-2025-10-31
Date: Wed, 07 Jan 2026 08:52:30 +0000
Message-ID: <477652.rc2667570953@nixpkgs.nixlore.dev>
In-Reply-To: <477652.patch.7774da5681ab@nixpkgs.nixlore.dev>
References: <477652@nixpkgs.nixlore.dev> <477652.patch.7774da5681ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477652#discussion_r2667570953
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -931,6 +931,7 @@ https://github.com/eddiebergman/nvim-treesitter-pyfold/,,
>  https://github.com/nvim-treesitter/nvim-treesitter-refactor/,,
>  https://github.com/PaterJason/nvim-treesitter-sexp/,HEAD,
>  https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,main,
> +https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,HEAD,nvim-treesitter-textobjects-legacy

I think they switched the default branch to main 

```suggestion
https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,master,nvim-treesitter-textobjects-legacy
```
