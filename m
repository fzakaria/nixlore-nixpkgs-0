From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-zig: 0-unstable-2024-10-13 -> 1.1.2-unstable-2025-09-10
Date: Tue, 02 Jun 2026 18:26:57 +0000
Message-ID: <527245.rc3343517729@nixpkgs.nixlore.dev>
In-Reply-To: <527245.patch.6b39d1c6a0d8@nixpkgs.nixlore.dev>
References: <527245@nixpkgs.nixlore.dev> <527245.patch.6b39d1c6a0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527245#discussion_r3343517729
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
> @@ -3178,10 +3178,10 @@
>    };
>  
>    zig = {
> -    version = "0-unstable-2024-10-13";
> -    url = "github:maxxnino/tree-sitter-zig";

This source is deprecated. The new source is the same that is used in `nvim-treesitter` and `helix/grammars.json`.
