From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Thu, 05 Nov 2026 16:50:35 +0000
Message-ID: <583340.rc4483331087@nixpkgs.nixlore.dev>
In-Reply-To: <583340.patch.c053c963753d@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.patch.c053c963753d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r4483331087
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/modules/generic.chapter.md b/doc/modules/generic.chapter.md
> @@ -13,4 +13,104 @@ list-id: configuration-variable-list
>  source: ../options-modules-generic-meta-maintainers.json
>  ```
>  
> +## `lib.genericModules.command-line` {#modules-generic-command-line}
> +
> +This module has the options that make the command line of a program.

Unclear what "the" refers to.
