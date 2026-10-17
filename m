From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sat, 17 Oct 2026 11:12:16 +0000
Message-ID: <572065.rc4302460106@nixpkgs.nixlore.dev>
In-Reply-To: <572065.patch.ec1851cf9972@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.patch.ec1851cf9972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4302460106
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -466,6 +245,118 @@ Checklist:
>  - Nix types aren't in code spans, because they are not code
>  - Nix types are capitalized, to distinguish them from the camelCase Module System types, which _are_ code and behave like functions.
>  
> +
> +## Syntax
> +
> +As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), all new documentation content should be written in [CommonMark](https://commonmark.org/) Markdown dialect.

new and existing alike. Where it's not commonmark yet contributors can help us migrate it.
