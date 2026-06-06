From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: add gpgme as runtimeDeps
Date: Sat, 06 Jun 2026 08:09:10 +0000
Message-ID: <528513.rc3366961193@nixpkgs.nixlore.dev>
In-Reply-To: <528513.patch.36310c6d3609@nixpkgs.nixlore.dev>
References: <528513@nixpkgs.nixlore.dev> <528513.patch.36310c6d3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528513#discussion_r3366961193
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -132,6 +132,8 @@
>    # tv.nvim dependency
>    television,
>    tree-sitter,
> +  #fugit2-nvim

```suggestion
  # fugit2-nvim
```
