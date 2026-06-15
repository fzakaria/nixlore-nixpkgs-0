From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlinkhub: 0.7.5 -> 0.8.8
Date: Mon, 15 Jun 2026 15:32:56 +0000
Message-ID: <531956.rc3414676452@nixpkgs.nixlore.dev>
In-Reply-To: <531956.patch.05e54eea8fd7@nixpkgs.nixlore.dev>
References: <531956@nixpkgs.nixlore.dev> <531956.patch.05e54eea8fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531956#discussion_r3414676452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
> @@ -2,30 +2,43 @@
> [...]
> +  ];
>  
>    buildInputs = [
>      udev
> +    pipewire
>    ];
>  
> +

```suggestion
```
the formatter demands this
