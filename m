From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: install avante executable
Date: Sat, 05 Sep 2026 21:30:25 +0000
Message-ID: <560296.rc3942115187@nixpkgs.nixlore.dev>
In-Reply-To: <560296.patch.eb53446b1726@nixpkgs.nixlore.dev>
References: <560296@nixpkgs.nixlore.dev> <560296.patch.eb53446b1726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560296#discussion_r3942115187
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
> @@ -94,7 +96,7 @@ vimUtils.buildVimPlugin {
>  
>    meta = {
>      description = "Neovim plugin designed to emulate the behaviour of the Cursor AI IDE";
> -    homepage = "https://github.com/yetone/avante.nvim";
> +    homepage = "https://github.com/avante-corp/avante.nvim";

sounds evil 😉
