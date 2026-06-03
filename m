From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn-3: init at 3.0.0-unstable-2026-06-02
Date: Wed, 03 Jun 2026 22:42:29 +0000
Message-ID: <527550.rc3352345244@nixpkgs.nixlore.dev>
In-Reply-To: <527550.patch.8bbc6640e765@nixpkgs.nixlore.dev>
References: <527550@nixpkgs.nixlore.dev> <527550.patch.8bbc6640e765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527550#discussion_r3352345244
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn-3/default.nix b/pkgs/development/python-modules/flash-attn-3/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  ];
> +
> +  enabledTestPaths = [
> +    "tests/"
> +  ];
> +
> +  disabledTestPaths = [
> +  ];

```suggestion
```
