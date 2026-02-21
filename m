From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jxscout: init at 0.9.4
Date: Sat, 21 Feb 2026 10:46:41 +0000
Message-ID: <490238.rc2836076063@nixpkgs.nixlore.dev>
In-Reply-To: <490238.patch.c33e4fb975cc@nixpkgs.nixlore.dev>
References: <490238@nixpkgs.nixlore.dev> <490238.patch.c33e4fb975cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490238#discussion_r2836076063
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13562,6 +13547,12 @@
>      matrix = "@katexochen:matrix.org";
>      name = "Paul Meyer";
>    };
> +  katok = {
> +    name = "katok";
> +    email = "kat.ok.timofey@gmail.com";

```suggestion
    email = "kat.ok.timofey@gmail.com";
    matrix = "@kat.ok:matrix.org"
```

You could add your matrix ID.
