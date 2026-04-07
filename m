From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{better-diagnostic-virtual-text,garbage-day-nvim,runner-nvim}: init
Date: Tue, 07 Apr 2026 16:05:23 +0000
Message-ID: <507562.rc3046314770@nixpkgs.nixlore.dev>
In-Reply-To: <507562.rc3045190966@nixpkgs.nixlore.dev>
References: <507562@nixpkgs.nixlore.dev> <507562.rc3045190966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507562#discussion_r3046314770
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -442,6 +443,7 @@ https://github.com/monkoose/fzf-hoogle.vim/,HEAD,
>  https://github.com/gfanto/fzf-lsp.nvim/,,
>  https://github.com/junegunn/fzf.vim/,,
>  https://github.com/NTBBloodbath/galaxyline.nvim/,,
> +https://github.com/Zeioth/garbage-day.nvim/,HEAD,

I'm not very habituated with how PR works. Do I need to accept those suggested changes myself? Or will a reviewer/maintaner do it?
If I need to do it myself, I saw there is a apply changes button, but it creates a new commit. To respect CONTRIBUTING.md do i need to reuse the name of the commit: vimPlugins.garbage-day-nvim: init at 1.4.0-unstable-2026-02-25 or is there a way to add this change retroactivally to the commit?
Thanks in advance, I'll try learning all of this so that next time I won't be that much of a bother.
