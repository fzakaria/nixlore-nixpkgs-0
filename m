From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.9 -> 0.5.10
Date: Sun, 21 Jun 2026 08:02:59 +0000
Message-ID: <533664.rc3448102222@nixpkgs.nixlore.dev>
In-Reply-To: <533664.patch.47d2fffb5b40@nixpkgs.nixlore.dev>
References: <533664@nixpkgs.nixlore.dev> <533664.patch.47d2fffb5b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533664#discussion_r3448102222
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -38,17 +38,17 @@ let
> [...]
>      repo = "continuwuity";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-4zs26kTqwkJV7x+Sm12LnR02bbyH0f6Itbz7bDKUyts=";
> +    hash = "sha256-oevEGYlAK/rMJhm200CkwerT5oVak8sJj0Fa6r6+J/Q=";
>    };
>  
> -  cargoHash = "sha256-T11ESuNg3BS54LtNJfhOoIgiyVL7VsdP4OeDI2nVBIk=";
> +  cargoHash = "sha256-uvMiFURXxkLbbbwq4pG5hevsLZHQ1wVfTNvzQRTQWxE=";

```suggestion
  cargoHash = "sha256-vykvV3LbFx4mlQVKkOwOjmGNNkFcljUeGpTjL0LFC5o=";
```
