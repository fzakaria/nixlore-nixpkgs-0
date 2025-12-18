From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-hcl: 1.1.0 -> 1.2.0
Date: Thu, 18 Dec 2025 17:04:39 +0000
Message-ID: <471772.rc2631873489@nixpkgs.nixlore.dev>
In-Reply-To: <471772.rc2631178899@nixpkgs.nixlore.dev>
References: <471772@nixpkgs.nixlore.dev> <471772.rc2631178899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471772#discussion_r2631873489
X-GitHub-Login: uncenter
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

We can merge this without changes though now that #472058 is through, correct?
