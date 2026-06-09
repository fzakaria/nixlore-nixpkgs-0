From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.guh-nvim: init at 2026-06-09
Date: Tue, 09 Jun 2026 06:23:56 +0000
Message-ID: <529754.rc3378357074@nixpkgs.nixlore.dev>
In-Reply-To: <529754.patch.ed6daf6a1ebf@nixpkgs.nixlore.dev>
References: <529754@nixpkgs.nixlore.dev> <529754.patch.ed6daf6a1ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529754#discussion_r3378357074
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -504,6 +504,7 @@ https://github.com/ellisonleao/gruvbox.nvim/,,
>  https://github.com/nvimdev/guard-collection/,,
>  https://github.com/nvimdev/guard.nvim/,,
>  https://github.com/nmac427/guess-indent.nvim/,,
> +https://github.com/justinmk/guh.nvim/,,

The tag is extremely outdated, we should use the latest commit

```suggestion
https://github.com/justinmk/guh.nvim/,main,
```
