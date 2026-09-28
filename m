From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Mon, 28 Sep 2026 15:13:10 +0000
Message-ID: <567803.rc4123837496@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4122504163@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4122504163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4123837496
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/styleguide.md b/doc/styleguide.md
> @@ -2,6 +2,454 @@
> [...]
>  Use this page as a reference and style guide for our internal and external documentation.
>  
> +## Syntax
> +
> +As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), all new documentation content should be written in [CommonMark](https://commonmark.org/) Markdown dialect.
> +
> +Additional syntax extensions are available, all of which can be used in NixOS option documentation.
> +The following extensions are currently used:

Agreed. How about a separate file? This is reference documentation.
