From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 22 Nov 2026 02:11:05 +0000
Message-ID: <502031.rc4656147136@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r4656147136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -1,52 +1,96 @@
> [...]
> +    cachetools
>      kubernetes
>      numpy
> -    poetry-core
> +    pandas
>      prometheus-api-client
>      prometrix
>      pydantic_1

```suggestion
    pydantic
```
