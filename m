From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: Misc cleanup
Date: Sun, 27 Sep 2026 08:42:38 +0000
Message-ID: <567371.rc4114683364@nixpkgs.nixlore.dev>
In-Reply-To: <567371.patch.d06348039d2f@nixpkgs.nixlore.dev>
References: <567371@nixpkgs.nixlore.dev> <567371.patch.d06348039d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567371#discussion_r4114683364
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -7,19 +7,20 @@ This directory houses the source files for the Nixpkgs manual.
> [...]
> +- Use **examples** first to show how to get something done.
> +- Keep **explanation** lean.
>  
> -Use our [styleguide](./styleguide.md) for more in depth guidance on writing good documentation.
> +Use our [style guide](./styleguide.md) for more in depth guidance on writing good documentation.
>  
> -Documentation about Nixpkgs belongs here, this includes 'getting-started'-guides and 'onboarding-guides' for *using* Nixpkgs and the language frameworks it ships.
> +Documentation about Nixpkgs belongs here. This includes getting started guides and onboarding guides for *using* Nixpkgs and the language frameworks it ships.

Nit: [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line)


```suggestion
Documentation about Nixpkgs belongs here.
This includes getting started guides and onboarding guides for *using* Nixpkgs and the language frameworks it ships.
```
