From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fs-watcher-lsp: init at 0.1.0
Date: Fri, 27 Mar 2026 09:07:41 +0000
Message-ID: <503907.rc2999803971@nixpkgs.nixlore.dev>
In-Reply-To: <503907.patch.8741e1d36f77@nixpkgs.nixlore.dev>
References: <503907@nixpkgs.nixlore.dev> <503907.patch.8741e1d36f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503907#discussion_r2999803971
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14877,6 +14877,12 @@
>      githubId = 61395246;
>      name = "Lampros Pitsillos";
>    };
> +  landreussi = {

Split this up into a second commit:
`maintainers: add landreussi`
