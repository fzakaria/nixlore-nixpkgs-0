From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE.md: add location of release notes
Date: Mon, 02 Nov 2026 00:10:38 +0000
Message-ID: <582013.rc4437942501@nixpkgs.nixlore.dev>
In-Reply-To: <582013.patch.9d6a23c6deca@nixpkgs.nixlore.dev>
References: <582013@nixpkgs.nixlore.dev> <582013.patch.9d6a23c6deca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582013#discussion_r4437942501
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -25,9 +25,9 @@ However, please do not remove the template, even when nothing is checked!
>    - [ ] [Package tests] at `passthru.tests`.
>    - [ ] [NixOS tests] in [nixos/tests].
>    - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
> -- Nixpkgs Release Notes
> +- Nixpkgs Release Notes in [doc/release-notes/]

```suggestion
- Nixpkgs Release Notes in [doc/release-notes]
```
