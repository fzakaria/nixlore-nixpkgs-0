From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tabby-terminal: init at 1.0.233
Date: Tue, 15 Jul 2025 05:55:37 +0000
Message-ID: <425256.rc2206463446@nixpkgs.nixlore.dev>
In-Reply-To: <425256.patch.07b6c56d78ce@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev> <425256.patch.07b6c56d78ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256#discussion_r2206463446
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,230 @@
> [...]
> +    "tabby-core"
> +    "tabby-local"
> +    "tabby-ssh"
> +    "tabby-terminal"
> +  ];
> +
> +in
> +stdenv.mkDerivation tabby

```suggestion
```
