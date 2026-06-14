From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes: init at 2.3.0
Date: Sun, 14 Jun 2026 07:06:07 +0000
Message-ID: <531516.rc3409164481@nixpkgs.nixlore.dev>
In-Reply-To: <531516.patch.9dc80cccf08c@nixpkgs.nixlore.dev>
References: <531516@nixpkgs.nixlore.dev> <531516.patch.9dc80cccf08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531516#discussion_r3409164481
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -34,7 +34,7 @@
>     If `github` begins with a numeral, `handle` should be prefixed with an underscore.
>     ```nix
>     _1example = {
> -     github = "1example";
> +   github = "1example";

Unrelated changes to `maintainer-list.nix`'s docstring.
