From: "enjeck" <enjeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] doc: apply styleguide to the Haskell languages-frameworks section
Date: Tue, 21 Jul 2026 08:51:07 +0000
Message-ID: <543687.rc3620724416@nixpkgs.nixlore.dev>
In-Reply-To: <543687.rc3620579323@nixpkgs.nixlore.dev>
References: <543687@nixpkgs.nixlore.dev> <543687.rc3620579323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543687#discussion_r3620724416
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,204 +1,161 @@
> [...]
> +Development environments come with trade-offs. See [](#haskell-limitations) for the constraints.
> +
> +## Quick start {#haskell-quick-start}
> +
> +Install a Haskell package:
> +
> +```console
> +$ nix-shell -p haskellPackages.lens

👀
