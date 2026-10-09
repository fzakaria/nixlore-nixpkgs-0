From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Fri, 09 Oct 2026 20:27:25 +0000
Message-ID: <572065.rc4234272967@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232324183@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4234272967
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -197,110 +76,11 @@ Watermelon
> [...]
> -:::
> -
> -Only acts on ASCII characters.
> -Unicode characters are passed through unchanged.
> -````
> +* prose follows the [style guide](./styleguide.md);
> +* source file follows custom [markdown syntax](#syntax);
> +* technical writing follows [Diátaxis](https://nix.dev/contributing/documentation/diataxis).

I did not mean the same thing! Maybe it could be more clear.

Technical writing would be with regard to _structure_, _form_, _intention_ – whereas _prose_ is a bit looser. Does the distinction make sense?
