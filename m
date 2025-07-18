From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 07:41:03 +0000
Message-ID: <426309.rc2215268201@nixpkgs.nixlore.dev>
In-Reply-To: <426309.patch.1014605687ad@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev> <426309.patch.1014605687ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309#discussion_r2215268201
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,21 +1,18 @@
> [...]
> 
>  - Built on platform:
>    - [ ] x86_64-linux
>    - [ ] aarch64-linux
>    - [ ] x86_64-darwin
>    - [ ] aarch64-darwin
> -- Tested, as applicable:
> +- Tested:

@llakala didn't like this in https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2210946922.
