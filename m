From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:45:05 +0000
Message-ID: <430180.rc2249269742@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249269742
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq-lsp/package.nix b/pkgs/by-name/jq/jq-lsp/package.nix
> @@ -29,7 +29,7 @@ buildGoModule rec {
>    ];
>  
>    meta = with lib; {
> -    description = "jq language server";
> +    description = "Jq language server";

Doesn't feel necessary
