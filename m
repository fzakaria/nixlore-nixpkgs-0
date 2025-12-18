From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-hcl: 1.1.0 -> 1.2.0
Date: Thu, 18 Dec 2025 13:49:29 +0000
Message-ID: <471772.rc2631178899@nixpkgs.nixlore.dev>
In-Reply-To: <471772.patch.84aa72993277@nixpkgs.nixlore.dev>
References: <471772@nixpkgs.nixlore.dev> <471772.patch.84aa72993277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471772#discussion_r2631178899
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -259,9 +259,9 @@
>    };
>  
>    hcl = {
> -    version = "1.1.0";
> +    version = "1.2.0";
>      url = "github:MichaHoffmann/tree-sitter-hcl";

Repo has moved. Redirect points to:
```suggestion
    url = "github:tree-sitter-grammars/tree-sitter-hcl";
```
