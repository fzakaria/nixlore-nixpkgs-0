From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE.md: add location of release notes
Date: Mon, 02 Nov 2026 00:11:02 +0000
Message-ID: <582013.rc4437943584@nixpkgs.nixlore.dev>
In-Reply-To: <582013.patch.9d6a23c6deca@nixpkgs.nixlore.dev>
References: <582013@nixpkgs.nixlore.dev> <582013.patch.9d6a23c6deca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582013#discussion_r4437943584
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -42,3 +42,5 @@ However, please do not remove the template, even when nothing is checked!
>  [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
>  [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
>  [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
> +[doc/release-notes/]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/
> +[nixos/doc/manual/release-notes/]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/

```suggestion
[doc/release-notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[nixos/doc/manual/release-notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes
```
